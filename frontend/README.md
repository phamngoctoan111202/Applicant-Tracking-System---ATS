# ATS Frontend Dashboard (Level 2+)

React-based dashboard for the Applicant Tracking System.

## Project Status

- **Level 1:** ✅ NocoDB interface (no React app needed)
- **Level 2:** 📅 This React dashboard (ready for implementation)
- **Level 3:** 🔜 Advanced features (planned)

## Prerequisites

- Node.js 18+ (check with `node --version`)
- npm 9+ (check with `npm --version`)
- Backend API running on http://localhost:3001
- NocoDB running on http://localhost:8080 (for Level 1 reference)

## Quick Start

### 1. Install Dependencies

```bash
cd frontend
npm install
```

### 2. Setup Environment

```bash
cp .env.example .env
# Update .env if needed (defaults should work for local development)
```

### 3. Start Development Server

```bash
npm start
```

Dashboard will open at: http://localhost:3000

### 4. Build for Production

```bash
npm run build
```

## Project Structure

```
frontend/
├── public/                  # Static files
│   └── index.html          # Main HTML file
│
├── src/
│   ├── components/         # Reusable components
│   │   ├── Layout/
│   │   │   ├── Header.jsx
│   │   │   ├── Sidebar.jsx
│   │   │   └── Footer.jsx
│   │   ├── Jobs/
│   │   │   ├── JobList.jsx
│   │   │   ├── JobForm.jsx
│   │   │   ├── JobCard.jsx
│   │   │   └── JobDetail.jsx
│   │   ├── Candidates/
│   │   │   ├── CandidateList.jsx
│   │   │   ├── CandidateForm.jsx
│   │   │   ├── CandidateCard.jsx
│   │   │   └── CandidateDetail.jsx
│   │   ├── Applications/
│   │   │   ├── ApplicationPipeline.jsx (Kanban view)
│   │   │   ├── ApplicationForm.jsx
│   │   │   ├── ApplicationCard.jsx
│   │   │   └── ApplicationDetail.jsx
│   │   ├── Interviews/
│   │   │   ├── InterviewForm.jsx
│   │   │   ├── InterviewList.jsx
│   │   │   └── InterviewDetail.jsx
│   │   └── Common/
│   │       ├── Button.jsx
│   │       ├── Modal.jsx
│   │       ├── Table.jsx
│   │       ├── SearchBar.jsx
│   │       └── Filter.jsx
│   │
│   ├── pages/              # Page components
│   │   ├── Dashboard.jsx   # Home/overview
│   │   ├── JobsPage.jsx
│   │   ├── CandidatesPage.jsx
│   │   ├── ApplicationsPage.jsx
│   │   ├── InterviewsPage.jsx
│   │   ├── LoginPage.jsx   # Authentication
│   │   ├── NotFoundPage.jsx
│   │   └── AnalyticsPage.jsx (Level 3)
│   │
│   ├── hooks/              # Custom React hooks
│   │   ├── useAuth.js      # Authentication
│   │   ├── useJobs.js      # Fetch/manage jobs
│   │   ├── useCandidates.js
│   │   ├── useApplications.js
│   │   ├── useApi.js       # Generic API hook
│   │   └── usePagination.js
│   │
│   ├── services/           # API integration
│   │   ├── api.js          # Axios instance
│   │   ├── jobsApi.js      # Jobs endpoints
│   │   ├── candidatesApi.js
│   │   ├── applicationsApi.js
│   │   ├── interviewsApi.js
│   │   └── authApi.js      # Authentication
│   │
│   ├── store/              # State management
│   │   ├── authStore.js    # User/auth state
│   │   ├── jobsStore.js
│   │   ├── candidatesStore.js
│   │   ├── applicationsStore.js
│   │   └── uiStore.js      # UI state (modals, filters, etc.)
│   │
│   ├── utils/              # Helper functions
│   │   ├── formatters.js   # Format dates, currency, etc.
│   │   ├── validators.js   # Input validation
│   │   ├── constants.js    # App constants
│   │   └── errorHandler.js # Error handling
│   │
│   ├── styles/             # Global styles
│   │   ├── globals.css
│   │   ├── tailwind.css
│   │   └── variables.css   # CSS custom properties
│   │
│   ├── assets/             # Images, fonts, icons
│   │   ├── images/
│   │   ├── icons/
│   │   └── fonts/
│   │
│   ├── App.jsx             # Main app component
│   ├── App.css
│   └── index.js            # React entry point
│
├── tests/                  # Test files
│   ├── unit/
│   ├── integration/
│   └── e2e/
│
├── .env.example           # Environment template
├── package.json          # Dependencies
├── README.md            # This file
├── tailwind.config.js   # Tailwind CSS config
└── postcss.config.js    # PostCSS config
```

## Available Scripts

```bash
# Development server with hot reload
npm start

# Build for production
npm run build

# Run tests
npm run test

# Lint code
npm run lint

# Format code
npm run format
```

## Features by Level

### Level 1 (Current)
- ❌ No React dashboard - Use NocoDB directly
- ✅ NocoDB provides all UI/UX needs

### Level 2 (This Project)
- 📅 **Dashboard Overview**
  - Key metrics (open positions, pending applications, etc.)
  - Recent activity feed

- 📅 **Jobs Management**
  - List/search/filter jobs
  - Create, edit, delete jobs
  - View job applications

- 📅 **Candidates Management**
  - Browse all candidates
  - Search by skills, location, etc.
  - View candidate profile & applications
  - Rate/tag candidates

- 📅 **Applications Pipeline**
  - Kanban view of application workflow
  - Drag-and-drop status updates
  - Filter by job, date, rating
  - Quick actions (email, schedule interview)

- 📅 **Interview Scheduling**
  - Schedule interviews
  - View interview calendar
  - Send interview notifications
  - Collect interview feedback

- 📅 **User Authentication**
  - Login/logout
  - JWT token management
  - Role-based access

### Level 3 (Future)
- 🔜 **Analytics Dashboard**
  - Recruitment metrics
  - Time-to-hire analysis
  - Candidate source ROI

- 🔜 **Resume Preview**
  - Display parsed resume
  - Download CV
  - View attachments

- 🔜 **AI Recommendations**
  - Candidate matching suggestions
  - Skill gap analysis

## Component Examples

### Using useApi Hook
```javascript
import { useApi } from '../hooks/useApi';

function JobList() {
  const { data: jobs, loading, error } = useApi('/api/v1/jobs', {
    query: { status: 'Open' }
  });

  if (loading) return <div>Loading...</div>;
  if (error) return <div>Error: {error.message}</div>;

  return (
    <div>
      {jobs.map(job => (
        <JobCard key={job.id} job={job} />
      ))}
    </div>
  );
}
```

### Using Zustand Store
```javascript
import { create } from 'zustand';

const useJobsStore = create((set) => ({
  jobs: [],
  setJobs: (jobs) => set({ jobs }),
  addJob: (job) => set((state) => ({
    jobs: [...state.jobs, job]
  }))
}));
```

### Form with Formik & Yup
```javascript
import { Formik, Form, Field } from 'formik';
import * as Yup from 'yup';

const validationSchema = Yup.object().shape({
  email: Yup.string().email().required(),
  password: Yup.string().min(6).required()
});

function LoginForm() {
  return (
    <Formik
      initialValues={{ email: '', password: '' }}
      validationSchema={validationSchema}
      onSubmit={(values) => { /* ... */ }}
    >
      <Form>
        <Field name="email" type="email" />
        <Field name="password" type="password" />
        <button type="submit">Login</button>
      </Form>
    </Formik>
  );
}
```

## API Integration

### Using Services
```javascript
import { jobsApi } from '../services/jobsApi';

// Fetch jobs
const jobs = await jobsApi.getAll({ status: 'Open' });

// Create job
const newJob = await jobsApi.create({
  title: 'Senior Developer',
  // ... other fields
});

// Update job
const updated = await jobsApi.update(jobId, {
  status: 'Closed'
});

// Delete job
await jobsApi.delete(jobId);
```

## State Management

The app uses **Zustand** for state management:

```javascript
// In store/authStore.js
export const useAuthStore = create((set) => ({
  user: null,
  token: null,
  login: async (email, password) => {
    const { user, token } = await authApi.login(email, password);
    set({ user, token });
  },
  logout: () => set({ user: null, token: null })
}));

// In components
import { useAuthStore } from '../store/authStore';

function Dashboard() {
  const { user, logout } = useAuthStore();

  return (
    <div>
      <h1>Welcome {user.name}</h1>
      <button onClick={logout}>Logout</button>
    </div>
  );
}
```

## Styling with Tailwind CSS

```jsx
function Button({ onClick, children }) {
  return (
    <button
      onClick={onClick}
      className="px-4 py-2 bg-blue-500 text-white rounded hover:bg-blue-600"
    >
      {children}
    </button>
  );
}
```

Or use MUI components:

```jsx
import Button from '@mui/material/Button';

function SubmitButton() {
  return <Button variant="contained">Submit</Button>;
}
```

## Testing

```bash
# Run all tests
npm test

# Run specific test file
npm test -- JobForm.test.jsx

# Run with coverage
npm test -- --coverage
```

Example test:
```javascript
import { render, screen } from '@testing-library/react';
import JobCard from '../JobCard';

describe('JobCard', () => {
  it('displays job title', () => {
    const job = { id: 1, title: 'Developer' };
    render(<JobCard job={job} />);
    expect(screen.getByText('Developer')).toBeInTheDocument();
  });
});
```

## Performance Optimization

- **Code Splitting**: React Router automatically splits code by routes
- **Lazy Loading**: Use `React.lazy()` for heavy components
- **Memoization**: Use `React.memo()` for pure components
- **State Management**: Keep state close to where it's used
- **API Caching**: Use React Query for automatic caching

## Debugging

- **React DevTools Browser Extension**
  ```
  Chrome/Firefox: Install "React Developer Tools"
  ```

- **Redux DevTools** (if using Redux for state)
  ```
  Browser extension available
  ```

- **Network Tab**
  ```
  Chrome DevTools → Network tab to monitor API calls
  ```

## Environment Variables

See `.env.example` for all options.

Key variables:
- `REACT_APP_API_URL` - Backend API endpoint
- `REACT_APP_URL` - Frontend public URL
- `REACT_APP_TOKEN_STORAGE` - Where to store JWT (localStorage/sessionStorage)
- Feature flags for Level 2/3 features

## Deployment

### Build for Production
```bash
npm run build
```

This creates an optimized build in the `build/` directory.

### Serve with nginx
See `config/nginx.conf` in the project root.

### Docker Deployment (Level 2+)
```dockerfile
FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build
EXPOSE 3000
CMD ["npm", "start"]
```

## Troubleshooting

### Port already in use
```bash
# Change port in .env
PORT=3001
```

### API connection error
```bash
# Check backend is running
curl http://localhost:3001/api/health

# Update REACT_APP_API_URL in .env
REACT_APP_API_URL=http://your-api-server.com
```

### Module not found
```bash
# Reinstall dependencies
rm -rf node_modules package-lock.json
npm install
```

## Learn More

- [React Documentation](https://react.dev/)
- [React Router](https://reactrouter.com/)
- [Zustand](https://docs.pmnd.rs/zustand/)
- [Tailwind CSS](https://tailwindcss.com/)
- [MUI Documentation](https://mui.com/)
- [React Query](https://tanstack.com/query/)

## Contributing

1. Follow existing code style
2. Use Prettier for formatting
3. Write tests for new features
4. Update documentation
5. Create pull request

## Support

For issues or questions, refer to:
1. Main project docs in `/docs/`
2. Backend docs in `/backend/README.md`
3. Component Storybook (to be added)

---

**Status:** Ready for Level 2 implementation
**Last Updated:** 2025-12-01
