# Hermes Rate Limiter Plugin - Standalone Repository

## ✅ Repository Created Successfully!

Location: `/mnt/c/Users/Le Van Tam/Desktop/hermes-rate-limiter-plugin`

## 📦 Repository Structure

```
hermes-rate-limiter-plugin/
├── .git/                    # Git repository (initialized)
├── .gitignore              # Git ignore file
├── LICENSE                 # MIT License
├── README.md               # Main documentation
├── install.sh              # Installation script (executable)
├── rate-limiter/           # Plugin files
│   ├── __init__.py        # Plugin registration
│   ├── plugin.yaml        # Plugin manifest
│   ├── rate_limiter.py    # Core rate limiting logic
│   ├── commands.py        # Slash command handlers
│   └── README.md          # Plugin documentation
└── tests/
    └── test_rate_limiter_plugin.py  # Test suite (16 tests)
```

## 📊 Statistics

- **Total Files**: 10
- **Total Lines**: 1,291
- **Test Coverage**: 16 tests
- **License**: MIT

## 🚀 Next Steps to Publish

### Step 1: Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `hermes-rate-limiter-plugin`
3. Description: `Cross-session rate limit guard for Hermes Agent side clients`
4. Visibility: Public (recommended) or Private
5. **DO NOT** initialize with README, .gitignore, or license (we already have them)
6. Click "Create repository"

### Step 2: Push to GitHub

```bash
cd /mnt/c/Users/Le\ Van\ Tam/Desktop/hermes-rate-limiter-plugin

# The remote is already configured, just push
git push -u origin main
```

### Step 3: Verify

Visit https://github.com/LVT382009/hermes-rate-limiter-plugin to verify the repository is live.

## 📝 Repository URL

Once published, the repository will be available at:
- **HTTPS**: https://github.com/LVT382009/hermes-rate-limiter-plugin
- **Git**: git@github.com:LVT382009/hermes-rate-limiter-plugin.git

## 🔧 Installation Instructions (for users)

### Option 1: Using install.sh (Recommended)

```bash
# Clone the repository
git clone https://github.com/LVT382009/hermes-rate-limiter-plugin.git
cd hermes-rate-limiter-plugin

# Run the installer
./install.sh
```

### Option 2: Manual Installation

```bash
# Clone the repository
git clone https://github.com/LVT382009/hermes-rate-limiter-plugin.git
cd hermes-rate-limiter-plugin

# Copy to Hermes plugins directory
cp -r rate-limiter ~/.hermes/plugins/
```

## 🎯 Features Included

✅ Cross-session rate limit tracking
✅ Retry amplification prevention
✅ Plugin hooks (pre_llm_call, post_llm_call)
✅ Runtime controls via /ratelimit commands
✅ Config persistence (enable/disable, default cooldown)
✅ Thread-safe atomic writes
✅ Comprehensive test suite (16 tests)
✅ Easy installation via install.sh
✅ Full documentation

## 📋 Slash Commands

```
/ratelimit status    # Show current rate limit status
/ratelimit clear     # Clear rate limit state manually
/ratelimit enable    # Enable the rate limiter
/ratelimit disable   # Disable the rate limiter
/ratelimit set <s>   # Set default cooldown time (seconds)
```

## 🧪 Testing

```bash
# Run the test suite
python3 -m pytest tests/test_rate_limiter_plugin.py -v

# Expected: All 16 tests pass
```

## 📄 License

MIT License - See LICENSE file for details.

## 👤 Author

LVT382009 (Le Van Tam)
- GitHub: https://github.com/LVT382009
- Email: levantam.98.2324@gmail.com

## 🔗 Related Links

- [Hermes Agent](https://github.com/NousResearch/hermes-agent)
- [PR #13936](https://github.com/NousResearch/hermes-agent/pull/13936) - Original PR to Hermes Agent

## 📝 Notes

- The repository is already initialized with git
- Initial commit is ready with all files
- Remote is configured but needs the repository to be created on GitHub first
- install.sh is executable and ready to use
- All plugin files are copied and tested
- Test suite is included and comprehensive

---

**Status**: Ready to publish! Just create the GitHub repository and push.
