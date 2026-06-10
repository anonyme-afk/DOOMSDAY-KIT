import React, { useRef, useMemo } from 'react';
import { Canvas, useFrame } from '@react-three/fiber';
import { Icosahedron, Ring, Sphere } from '@react-three/drei';
import * as THREE from 'three';

function Core() {
  const meshRef = useRef<THREE.Mesh>(null);
  const ringRef1 = useRef<THREE.Group>(null);
  const ringRef2 = useRef<THREE.Group>(null);
  const ringRef3 = useRef<THREE.Group>(null);

  useFrame((state) => {
    const t = state.clock.elapsedTime;
    if (meshRef.current) {
      meshRef.current.rotation.y = t * 0.1;
      meshRef.current.rotation.x = t * 0.05;
    }
    if (ringRef1.current) ringRef1.current.rotation.x = t * 0.2;
    if (ringRef2.current) ringRef2.current.rotation.y = t * -0.15;
    if (ringRef3.current) ringRef3.current.rotation.z = t * 0.08;
  });

  return (
    <group>
      {/* Outer Holographic Cage */}
      <Icosahedron ref={meshRef} args={[2.5, 2]}>
        <meshBasicMaterial color="#4CAF50" wireframe transparent opacity={0.06} />
      </Icosahedron>
      
      {/* Inner Node */}
      <Icosahedron args={[2.5, 0]} scale={0.92}>
        <meshBasicMaterial color="#4CAF50" wireframe transparent opacity={0.12} />
      </Icosahedron>

      {/* Solid Core Abyss */}
      <Sphere args={[2.2, 32, 32]}>
        <meshBasicMaterial color="#0A0C09" />
      </Sphere>

      {/* Gyroscopic Rings */}
      <group ref={ringRef1}>
        <Ring args={[3.2, 3.22, 64]} rotation={[Math.PI/2, 0, 0]}>
          <meshBasicMaterial color="#4CAF50" transparent opacity={0.2} side={THREE.DoubleSide} />
        </Ring>
      </group>
      <group ref={ringRef2}>
        <Ring args={[3.6, 3.61, 64]} rotation={[0, Math.PI/2, 0]}>
          <meshBasicMaterial color="#FFA000" transparent opacity={0.15} side={THREE.DoubleSide} />
        </Ring>
      </group>
      <group ref={ringRef3}>
        <Ring args={[4.0, 4.01, 64]} rotation={[Math.PI/4, Math.PI/4, 0]}>
          <meshBasicMaterial color="#4CAF50" transparent opacity={0.1} side={THREE.DoubleSide} />
        </Ring>
      </group>

      <DataParticles />
    </group>
  );
}

function DataParticles() {
  const count = 2000;
  const positions = useMemo(() => {
    const p = new Float32Array(count * 3);
    for (let i = 0; i < count; i++) {
      const theta = Math.random() * 2 * Math.PI;
      const phi = Math.acos(Math.random() * 2 - 1);
      const r = 2.4 + Math.random() * 1.8;
      p[i * 3] = r * Math.sin(phi) * Math.cos(theta);
      p[i * 3 + 1] = r * Math.sin(phi) * Math.sin(theta);
      p[i * 3 + 2] = r * Math.cos(phi);
    }
    return p;
  }, []);

  const ref = useRef<THREE.Points>(null);
  useFrame((state) => {
    if (ref.current) {
      ref.current.rotation.y = state.clock.elapsedTime * 0.05;
      ref.current.rotation.z = state.clock.elapsedTime * 0.02;
    }
  });

  return (
    <points ref={ref}>
      <bufferGeometry>
        <bufferAttribute attach="attributes-position" count={positions.length / 3} array={positions} itemSize={3} />
      </bufferGeometry>
      <pointsMaterial size={0.025} color="#4CAF50" transparent opacity={0.3} sizeAttenuation />
    </points>
  );
}

export default function Hologram() {
  return (
    <div className="fixed inset-0 z-0 pointer-events-none mix-blend-screen bg-transparent">
      <Canvas camera={{ position: [0, 0, 8], fov: 60 }}>
        <fog attach="fog" args={['#0A0C09', 5, 12]} />
        <Core />
      </Canvas>
    </div>
  );
}
