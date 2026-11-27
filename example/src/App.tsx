import { Text, View, Button, StyleSheet } from 'react-native';
import { trigger } from '@junkwon91/rn-haptics';

export default function App() {
  return (
    <View style={styles.container}>
      <Text>햅틱 테스트</Text>
      <Button title={'진동!'} onPress={() => trigger('success')} />
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
});
