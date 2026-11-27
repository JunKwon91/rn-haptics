import { Text, View, Button, StyleSheet } from 'react-native';
import { trigger } from '@junkwon91/rn-haptics';

export default function App() {
  return (
    <View style={styles.container}>
      <Text>햅틱 테스트</Text>
      <View style={styles.buttons}>
        <Button title="success" onPress={() => trigger('success')} />
        <Button title="warning" onPress={() => trigger('warning')} />
        <Button title="error" onPress={() => trigger('error')} />
        <Button title="unknown" onPress={() => trigger('unknown')} />
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  buttons: {
    marginTop: 16,
    gap: 12,
  },
});
