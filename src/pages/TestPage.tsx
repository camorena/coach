// src/pages/TestPage.tsx
import React from 'react'

const TestPage: React.FC = () => {
  return (
    <div className="min-h-screen p-8">
      <h1 className="text-3xl font-bold text-primary mb-4">
        Tailwind Test Page
      </h1>

      <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div className="bg-blue-500 text-white p-4 rounded-lg">
          Basic Tailwind Blue Box
        </div>

        <div className="bg-primary text-white p-4 rounded-lg">
          Custom Primary Color Box
        </div>

        <div className="card">Card Component Class</div>

        <button className="btn-primary">Button Primary Class</button>
      </div>
    </div>
  )
}

export default TestPage
