Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065439;
	b=BpR03lzN9V/dcj31It2Bb+GoKHPiarFvCvNK9IwGb8q7hT6URYmbzaHhmJY4COLjGmjq
	 2RikxziienBoJ3A+6v5owj5lKlBAmadKcDWiACDmuj1jnmp2YGq+y/WtFLqlYwm0DZq7n
	 e/g/pIn0J61XOdE2n6v1Leylf2dP4+WCzZ5sVKG2F3C9nr/owXyUztQzyg2k1yqMAu6T7
	 h9acPr6wDOGiSnPxCvpSqo0fzr+YREZ6iPsTTNHwh9eJoulsLHaWv1Tz6HZLyTDEZFdNg
	 g7Sa/Iuudk7MoZdiR7/E1Fez1GJ8bW7o/LUab+ZdTqjwNssgN/z78jcRAxQCIQNH9CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IKi1Kxu1H2ZCfjQg2wIE762w6fZRo7DCNEPHVaxv0qY=;
	b=guvnvqVphcNG8h0FNMgbHiEl3NY4zUz75AUM5ql72R/sLuj2b90f1zL1X0REGS4GpBu8
	 4VilI8/yzTuJWac4z9FvNq73FOaoQaPTFosf1BAVengB8jzISVuQ1oxxI+dPpf8dN7d5j
	 MiK9S1isH3qcONP4D1LbIOx3Kipo3sjMZwXNc6XUFZ5YojSVD8yUqVFzgWL76TXJ3Uejj
	 NaKL5DPzK712kGY2apQAMYm2D+ooU3U0xddz4In9QasmAu9iEKb+JGTw+YuFutCWbk5Bf
	 PaLYwuR4oGk/cLkkttFU8NMCgGxsMUAxYMhe1Kxt1laUwPwrTOqJt2J9ATfGDfhUMAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hectorzelaya.dev;
	spf=none smtp.mailfrom=hectorzelaya.dev;
	dkim=pass header.d=hectorzelaya.dev header.i=@hectorzelaya.dev header.a=rsa-sha256 header.s=google header.b=JduVpKp2;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06FA606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 22:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hectorzelaya.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=hectorzelaya.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hectorzelaya.dev header.i=@hectorzelaya.dev header.a=rsa-sha256 header.s=google header.b=JduVpKp2
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b91abf6b56so16437097b3.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 14:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hectorzelaya.dev; s=google; t=1798065436; x=1798670236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IKi1Kxu1H2ZCfjQg2wIE762w6fZRo7DCNEPHVaxv0qY=;
        b=JduVpKp2M9gdnaioWwwU2S5mLwyP6EhgEG9a/pN0UlT1XjqtC/QEg0LHAbjD/8W6p8
         4pLllHZE8KhY+iUs8r6IlxNlWbd1WCY/m9GCgYsmliZEQ061ybxI3Wl2zs8gBYfvN+oS
         FGM0lHSOog4ZPbN0JmlCij6SO+sBEbE8OnkO80Ip+bbbDi8BI9hT3ethD8SpSAZuVsM8
         TRrPwuP3Ipa6nTooiVPXkkLzkGqY1SphHVMlAVGysxTC3DPiWeZ9upY8hKp+zEgIq312
         2i+1bQsLPGfbNswLbUpLoPssjZ/gizmh93Mu023EVl6w9ciHF+81xoy+RZmkv+kI2wKX
         RwJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798065436; x=1798670236;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IKi1Kxu1H2ZCfjQg2wIE762w6fZRo7DCNEPHVaxv0qY=;
        b=RGRtUuM58HowTc5kp94soOF1F+cn8z7khEz3+fVsU9GxHXR0jSiPAjSd8rebMVcNEg
         t2ZrGXc1Gl5qrwF0Ji779NfObvnXZ7bALorVT1Z9ngOUgzDGP0wFB6xUIE+nknOsxbzj
         ue78bF9yIO+ndxKT6ufVItJQbHyh/RErquwnlJDc5PNLP+LJHsc1fCSmPbY5tnLPUaL1
         Nf2gCUUNAB+rJtQRTmfL2Faag/TNA/pv/ZE2MEyWz2pvnFK3RB9n+DoxMW8uxF404xcu
         sZaiHwkLePG9SaRp6HTWE5y0CYkB39xui9ZFkkW1a7eviniymYiyE7ThJalKc5q2UwwF
         atNA==
X-Gm-Message-State: AB4q+uEqJpPVBShUDUBAryGYeJ+5bN6hErDdC8kHzbEAvtQ9Tkd3szJ0
	aPGsVK8wt2Qgv24oNJPZ7qSqcdths5HYQp0yVgDa5zCocRozMXqHPKj4LvLFxS7/6uZkM7NNqBm
	rSkbRw4L6
X-Gm-Gg: AZFdTZf/Uo5MKpZgNkIM+2y2rIWHrYX9rW7pEbzsish1PiizhZydmd8S1fXWlomzLu6
	gY+hO89/gRNgvhD8XwYaJAkE3//usXa/FKNc8bJkgyKOMgr4iUjGNnEHzrMqx7Gd7BEtW0AXoC7
	QZtaumCmVxBmFK1XuvLILqwjjYRrj7X2xSogVrhLoEOc85lY7xMjE0iss4+RW0MLX9MT4SpPnuD
	/s7nrQC6JEU4G7Q4hp/c4h8VfDvNloxpzpHz9ikbeqpjhTroSBWlFRgcs6JN5EvHXNDCUITbss8
	GmxlS37IrvjqSoUps7WYXkmsKnrWmY6MWsESPLN6htBn+AU6fww38i+hAeO4DftImljPNtDHz1J
	GkjsZTdhMjIgsRmjQ0piZrufhBT1at5x8KbWy8PhrDHVUshVItr4zLcVkN+esg5zkuei03jrOjB
	/+DlezV7lFmj9TT/mwCkNKLIVnXPk6PSoqEzPyx6gOAAn/hDVY2TdFUO3STHU8ja2NQ2ZFX0bzo
	uUpjTcoXJf0pUnwOcF8SWbr2GaNshunrU7vD6VIU5Y8/PsKN1QJMl/CHnH7mfmn1b6QTmMpaXCZ
	BIgcN2TcBnrNwdsICXkgqQEIlY90bDnAd8b3WPimRSRDbIW09wZ/Hw==
X-Received: by 2002:a05:690c:e082:b0:8b9:14bb:fc23 with SMTP id 00721157ae682-8b919379d65mr16364467b3.65.1798065436588;
        Wed, 23 Dec 2026 14:37:16 -0800 (PST)
Received: from g14-laptop ([190.150.67.195])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef25dbsm68102037b3.34.2026.12.23.14.37.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:37:16 -0800 (PST)
From: Hector Zelaya <hector@hectorzelaya.dev>
To: linux-bluetooth@vger.kernel.org
Cc: Hector Zelaya <hector@hectorzelaya.dev>
Subject: [PATCH BlueZ 0/2] Add RoleSwitch option for profile listeners
Date: Wed, 23 Dec 2026 16:36:46 -0600
Message-ID: <20261223223648.190146-1-hector@hectorzelaya.dev>
X-Mailer: git-send-email 2.53.0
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

A2DP and AVRCP register their L2CAP listeners with BT_IO_OPT_CENTRAL
set. The kernel combines the role switch flag of all listeners per
adapter (l2cap_connect_ind()), so hci_conn_request_evt() asks to become
Central in HCI_Accept_Connection_Request for every incoming ACL,
including HID devices that never use those PSMs.

A bonded Hori "Lic Pro Controller" (Switch Pro Controller clone,
0f0d:00f6, CoD 0x000508) mostly fails to reconnect when the host
requests the role switch on accept: either Authentication Failure (0x05)
with the correct stored link key, or Remote User Terminated Connection
(0x13) about 300 ms after Connect Complete, before authentication. When
the host stays Peripheral, the controller starts the role switch itself
right after Connect Complete, the host still ends up Central, and the
connection completes.

Tested on an Intel 8087:0032 adapter:

  RoleSwitch=true (default): Central requested, 13 accepts, 2 auth
                             failures, early drops, about 1 in 10 Home
                             presses connects
  RoleSwitch=false:          Peripheral requested, 0 auth failures,
                             10 of 10 Home presses connect, A2DP and
                             AVRCP still work

The default stays true, so behavior only changes when the option is
set. The option is in [General] rather than [AVDTP]/[AVRCP] because the
kernel applies it per adapter, so per-profile values would not give
real control.

An alternative would be a kernel change in hci_conn_request_evt() that
skips requesting Central when the Class of Device major class is
Peripheral. That fixes HID devices without configuration but changes
the default for everyone. Happy to look at that instead if preferred.

The analysis, patches and test tooling were prepared with an AI coding
assistant (Kiro); I reviewed the changes and ran the hardware tests
above myself.

Hector Zelaya (2):
  main.conf: Add RoleSwitch option
  audio: Honor RoleSwitch in A2DP/AVRCP listeners

 profiles/audio/a2dp.c  | 2 +-
 profiles/audio/avrcp.c | 2 +-
 src/btd.h              | 1 +
 src/main.c             | 4 ++++
 src/main.conf          | 8 ++++++++
 5 files changed, 15 insertions(+), 2 deletions(-)

-- 
2.53.0

