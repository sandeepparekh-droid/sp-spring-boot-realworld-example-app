package io.spring.application;

import io.spring.core.user.User;
import io.spring.core.user.UserRepository;
import java.util.Optional;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.stereotype.Service;

@Service
public class CachedUserService {

  private final UserRepository userRepository;

  public CachedUserService(UserRepository userRepository) {
    this.userRepository = userRepository;
  }

  @Cacheable(value = "users", key = "#id")
  public Optional<User> findById(String id) {
    return userRepository.findById(id);
  }
}
