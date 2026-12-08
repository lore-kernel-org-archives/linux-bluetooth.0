Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743022;
	b=4YnTLyhX7RkAQOfUk42T+zeAH8qmRZAEkdnokYaaQ+NAGkJWAcb3GKf/uo0QXXIFlnkU
	 Ki7CffdG/tbdJ6LisM6G9lCEb/MV7Jt1NqCKOZ2QH9fThZNttxYHgEq4d5i7r7DuB3MWv
	 7Un8sPZAlPHutimRS8uEUKLHHUJZTJ4A4R9SOBV5CS6yK55hSCcREkrJ9PP0fTjhymwX1
	 8h4AP/JIfCOwOcvNdP3RvzynodI9qQAWL1imDQ4JkxOrmuRzqjmBaEhH7GmtnFDXlYL5s
	 kficyDqSQF4IRkJELS0RBgxrovSZHH2d5O4ryEukzGZQu7Xqlp7ZvwmG8A2jNSLqohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7ga2VVomiHqfrba5C5nE3U2Pjdeog3XqT3dCEg5xxRU=;
	b=4kr4EgJczQfcQE7iwq6BB3kuOHXSX4d0r3hSztpvG7Jop7Y89NhI4by7xJy8NoIiQsqF
	 j9X25wvMBO5BM+EILH+N/dVe7yvfnUw74Y52JGk3Kp8aAWQnVkJ3bdvxFMnGPNX2iQ0HN
	 StIPnOACJ8uPLH16kU+kCKiXeR3kEER2keKNbTtmmMiCBPrNgKEcCIBMSizzz4YxX5Z23
	 v6E2zLfvUXQm3yVrDYbdWwnSsgUHZ2Cm5uXpk9NgleF7zgpIDkeZUUTdhH5/EkPK8LlAI
	 r/kgSQvXcnxrhPAkUJVrDQFGucKYX0h/kavH4C+UkHrJBkvv+RQlPvK1gL016hkMLSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAWjW3vN;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182BD606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 15:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182BD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAWjW3vN
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so6040738c88.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 07:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743021; x=1797347821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7ga2VVomiHqfrba5C5nE3U2Pjdeog3XqT3dCEg5xxRU=;
        b=wAWjW3vNIIPVCsDEPkv/aRw0J1OCl4XZ+tyD8yIwrp+WalhOdb2h3lqMsWz1bMWSaf
         B6Igsgf8z5EGJe4ql3IqRoqfdlcKXx3MVAHbrbKQ3miPLX5jcrYemY5JOJx2H+a9fNSA
         4PknSqv8xgp0EBEtx/FIqmMQrB33UnMUfBNBzmGgoHnjrnIz1oHSCVaTRJnUvhgGuWhF
         sL7x3GI25R8cEaRDMyoND4C2B5KRp15QkCDKdtI1KuTomEUURZtvDlhPQpdFkl+gZBM/
         bWhFWX4MjAohHOIR2SFt44g6RPlfkWajOcW7WIWV5uqLQeCHUD+NtJICKMmvRw8s5cg2
         +Fpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743021; x=1797347821;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ga2VVomiHqfrba5C5nE3U2Pjdeog3XqT3dCEg5xxRU=;
        b=ZFIG5VXQOVqh/QBbOF1SsDVvRdSCWZypBKwtXm5mkbnPDkn6EWxMIkteEgpe6/s6Ua
         UbKf5TQf0iBH+fGj67XJbT5bU2mq7/kK4REHz6jQYPCU73UC6ZYaY5yL4jeyDEAYe5fC
         32XuwMTfpWEimF+/IY7PD6vJ6N90puVezDS+oOLHtdve9/5Bo4QWJgzHFqVO1N3zRr1u
         wiNMY6olvfImYJjcUfx33SGkFvVqjQNRyG5Im8wDEjv4y/Eiv55pg/oqd/TAw7aA72+U
         AhqOc2iv+HAbzaKWlE0xMN0lyjPHX4uvYAP4gk86G7DadIfyYGVAVSbAMahApknhD81Q
         7SKQ==
X-Forwarded-Encrypted: i=1; AL+hErEL9ooT3Uxm/xOfMt2p5Nn0SvoK6YjfmwBiMw0RC0L/HR8NG/ZnQu7jwlAfcHXVPi5D6qKlk0tUsZnhH76dSWg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xuPG/17TKNg1VNM96dV8g4tezLmhWxC34nEvr9m7qWcfiUuej
	XLp5uIV/9CCYZ+y05NT7EAOaPnxId0ZhJSLch7WY24t2QyTqkcgLTGflCqJe39Tg
X-Gm-Gg: AZFdTZcTM0DUx4DA6GrNtk/Np+o3zX+fW4UzIFipU3rsropd/bnjiHgg2l7e5luO9bI
	SM8gBwODOeLFETTgDm2C4ywBf2L+q9aT/iVaGYyOqGOWu3y4X+x8RAnwDzmTC9gUBJQ1MfJ8gWe
	40IL3Ulfok6/kdLiwbDINXyYiR48SJm+nq2HC/88sbcraKsEvNeMAZmhS6DD+id1HulW0K7Odko
	D6c0z/+cyl15aFtJM4Co/Lq/cQj91RunCIEDvA3TB2NZTmuebJMMnT9ceSnSZOXhqGncYWj0YNJ
	kXsyqbU9TUcXbDnMkNvMNBD5yVLLW3EBz6NlvFdn0wr2pHKJkGgvY6bUaDV75X2sBzd0DIl/Q6x
	XZh6YHBNKI4iRtzm41llNsOvMWgSfbh/ZaGzM60qMKjJaZuab0oNnhueXtHHTV+GLi694uDLx5M
	if4CyrG080gP000EpxI9NBUoCKoW2ZXVXP3AiJdkF135iqSa9Bgc3wNac2AZ9LT4MrF10sCUxg+
	BlTujqv0B0nnioufHIbkaItsQx84pmhXQfTotrgjQiEKSv2oNrQsA1YKEEHXI8T5D3jZN4pTpwm
	Zqm8i8H8rEBrnkPsbRR69wjg7ZtZog8jBxf9T6vzZOD4ha8vU5SLvLEFBi5xYvzzQrA0Bw==
X-Received: by 2002:a05:701b:2604:b0:1b2:490b:6fdd with SMTP id a92af1059eb24-1b5d70f166emr16332662c88.24.1796743020767;
        Tue, 08 Dec 2026 07:17:00 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm44935767c88.7.2026.12.08.07.16.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 07:17:00 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Johan Hedberg <johan.hedberg@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] Bluetooth: Fix BR/EDR link key PIN length handling
Date: Tue,  8 Dec 2026 23:16:04 +0800
Message-ID: <20261208151606.62341-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Legacy BR/EDR pairing (HCI_LK_COMBINATION) requires a 16-byte PIN to
qualify for BT_SECURITY_HIGH. Two bugs currently break link_key->pin_len
tracking.

First, commit c82b6357a546 ("Bluetooth: hci_event: Fix not using key
encryption size when its known") in v6.15 made hci_conn_key_enc_size()
return &key->pin_len, overwriting the stored PIN length with the link's
negotiated encryption key size and reading the PIN length back as a
cached key size.

Second, commit cb6f3f7ace0e ("Bluetooth: Fix setting
conn->pending_sec_level value from link key") in v3.19 left the pin_len
argument to hci_add_link_key() hardcoded to 0 in
hci_link_key_notify_evt(), losing the PIN length on new pairings and
zeroing it on HCI_LK_CHANGED_COMBINATION updates.

The series is bisectable. Patch 1 gives struct link_key a dedicated
enc_size field; applied alone, it fixes the BT_SECURITY_HIGH bypass and
false key-size downgrade checks while returning 16-byte PIN reconnects
to their behavior before the key-size aliasing change. Patch 2 restores
storing and preserving pin_len for legacy combination keys. On trees
carrying the key-size change above, apply patch 1 first so restored PIN
lengths are not treated as encryption key sizes.

Zhao Li (2):
  Bluetooth: Store link key encryption size separately
  Bluetooth: Fix PIN length stored for BR/EDR link keys

 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_conn.c         |  2 +-
 net/bluetooth/hci_core.c         | 11 ++++++++---
 net/bluetooth/hci_event.c        |  3 +--
 4 files changed, 11 insertions(+), 6 deletions(-)


base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
-- 
2.56.1

