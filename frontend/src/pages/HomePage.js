import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import ProductList from '../components/ProductList';

const HomePage = () => {
  const [tapCount, setTapCount] = useState(0);
  const navigate = useNavigate();

  const handleTitleTap = () => {
    const newTapCount = tapCount + 1;
    setTapCount(newTapCount);
    if (newTapCount >= 5) {
      navigate('/admin');
      setTapCount(0);
    }
  };

  return (
    <div>
      <h1 onClick={handleTitleTap}>Welcome to the Kids Fashion Hub</h1>
      <ProductList />
    </div>
  );
};

export default HomePage;
