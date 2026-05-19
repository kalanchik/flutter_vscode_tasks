# read feature name
read -p "Feature name (snake_case): " FEATURE_NAME

if [ -z "$FEATURE_NAME" ]; then
  echo "❌ Feature name cannot be empty"
  exit 1
fi

BASE="lib/features/$FEATURE_NAME"

# Create folders
mkdir -p \
  "$BASE/data/models" \
  "$BASE/data/sources" \
  "$BASE/data/repository" \
  "$BASE/domain/entity" \
  "$BASE/domain/use_case" \
  "$BASE/domain/repository" \
  "$BASE/presentation/bloc" \
  "$BASE/presentation/view" \
  "$BASE/presentation/widgets"

# Create files
touch "$BASE/data/repository/${FEATURE_NAME}_repository_impl.dart"
touch "$BASE/domain/repository/${FEATURE_NAME}_repository.dart"
touch "$BASE/domain/use_case/${FEATURE_NAME}_use_case.dart"
touch "$BASE/presentation/view/${FEATURE_NAME}_screen.dart"

echo "✅ Feature '$FEATURE_NAME' created at $BASE"