import React, { createContext, useContext, useState, useEffect, ReactNode } from 'react';

// Define user type
interface User {
  id: string;
  email: string;
  name?: string;
  avatar?: string;
  role: 'user' | 'coach' | 'admin';
}

// Define auth context type
interface AuthContextType {
  user: User | null;
  isAuthenticated: boolean;
  isLoading: boolean;
  login: (email: string, password: string) => Promise<void>;
  signup: (email: string, password: string, name: string) => Promise<void>;
  logout: () => Promise<void>;
  forgotPassword: (email: string) => Promise<void>;
  resetPassword: (token: string, password: string) => Promise<void>;
  updateProfile: (data: Partial<User>) => Promise<void>;
}

// Create the auth context
const AuthContext = createContext<AuthContextType | undefined>(undefined);

// Auth provider props
interface AuthProviderProps {
  children: ReactNode;
}

// Create the auth provider component
export const AuthProvider: React.FC<AuthProviderProps> = ({ children }) => {
  const [user, setUser] = useState<User | null>(null);
  const [isLoading, setIsLoading] = useState(true);

  // Check for existing session on mount
  useEffect(() => {
    const checkAuth = async () => {
      try {
        // Here you would normally check for an existing session
        // For now, just simulate a loading state
        setTimeout(() => {
          setIsLoading(false);
          // For development, you can uncomment this to simulate a logged-in user
          // setUser({
          //   id: '123',
          //   email: 'user@example.com',
          //   name: 'Test User',
          //   role: 'user'
          // });
        }, 500);
      } catch (error) {
        console.error('Auth check failed:', error);
        setIsLoading(false);
      }
    };

    checkAuth();
  }, []);

  // Auth methods (placeholder implementations)
  const login = async (email: string, password: string) => {
    setIsLoading(true);
    try {
      // Placeholder for actual login logic
      console.log('Login attempt with:', email, password);
      
      // Simulate successful login
      const mockUser = {
        id: '123',
        email: email,
        name: 'Test User',
        role: 'user' as const
      };
      setUser(mockUser);
      
      // Store in localStorage (temporary solution)
      localStorage.setItem('auth_user', JSON.stringify(mockUser));
    } catch (error) {
      console.error('Login failed:', error);
      throw error;
    } finally {
      setIsLoading(false);
    }
  };

  const signup = async (email: string, password: string, name: string) => {
    setIsLoading(true);
    try {
      // Placeholder for actual signup logic
      console.log('Signup attempt with:', email, password, name);
      
      // Simulate successful signup
      const mockUser = {
        id: '123',
        email: email,
        name: name,
        role: 'user' as const
      };
      setUser(mockUser);
      
      // Store in localStorage (temporary solution)
      localStorage.setItem('auth_user', JSON.stringify(mockUser));
    } catch (error) {
      console.error('Signup failed:', error);
      throw error;
    } finally {
      setIsLoading(false);
    }
  };

  const logout = async () => {
    setIsLoading(true);
    try {
      // Placeholder for actual logout logic
      localStorage.removeItem('auth_user');
      setUser(null);
    } catch (error) {
      console.error('Logout failed:', error);
      throw error;
    } finally {
      setIsLoading(false);
    }
  };

  const forgotPassword = async (email: string) => {
    try {
      // Placeholder for forgot password logic
      console.log('Password reset requested for:', email);
    } catch (error) {
      console.error('Forgot password failed:', error);
      throw error;
    }
  };

  const resetPassword = async (token: string, password: string) => {
    try {
      // Placeholder for reset password logic
      console.log('Password reset with token:', token);
    } catch (error) {
      console.error('Reset password failed:', error);
      throw error;
    }
  };

  const updateProfile = async (data: Partial<User>) => {
    setIsLoading(true);
    try {
      // Placeholder for update profile logic
      if (user) {
        const updatedUser = { ...user, ...data };
        setUser(updatedUser);
        localStorage.setItem('auth_user', JSON.stringify(updatedUser));
      }
    } catch (error) {
      console.error('Update profile failed:', error);
      throw error;
    } finally {
      setIsLoading(false);
    }
  };

  const value = {
    user,
    isAuthenticated: !!user,
    isLoading,
    login,
    signup,
    logout,
    forgotPassword,
    resetPassword,
    updateProfile,
  };

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
};

// Hook to use the auth context
export const useAuth = () => {
  const context = useContext(AuthContext);
  if (context === undefined) {
    throw new Error('useAuth must be used within an AuthProvider');
  }
  return context;
};

export default AuthContext;
