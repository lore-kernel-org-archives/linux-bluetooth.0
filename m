Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713533;
	b=wDssEGzcgcaHFHCceHAKE+kFAcZHj/y/X55vPyOtrrMTf0mvjPUrTATwUSOTY3/66Ac/
	 chueSqQPoHOxHHXjjHsNMh82/rfta8uM2ajbHvmW6Z6nK4wtoGd+eo8fPrdhAV+vrXx7R
	 jd3n0rL10bGBbWcVh5O+AV6zz8A0VJIXGNA4/QqVzpHBMKK52RzpO0nD7NVYX31QAxf7V
	 MuI8R5MREx96fZ9vArSMHJkyhMKmagEhZTLabWzmskTztu1gCmU8jYIOxgjsxtFVLLPAv
	 960vBz2D/nUZH9YzFxhyn9CcpztF+ZKuC9cJrqYQgOuR1sa/jh07Ta77J0/D1bd9Ngg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=g6iPnE3w2Q8NnH0O/U40v+MRyr97ZUmZ1XzcTQt4LQs=;
	b=f1OwsMj8/07Q+vdzbl934tr+K2MzX0IQEaUL6BYSFL76oonkFlcM4q5cp7JLMi6+c2YG
	 QPmQlnGoPuK3iYk1Pfq5dq+1pa45UiOOx74R5FOIprZApbQOwKmHXOovmtrEfr4sG3PEL
	 Y7ehZFBuL3CaoZnroAQpB2ct13cCi0Tfk81qUWAcrwuAw1uEyMaEi46MofeyM9/uaH9hV
	 mXWy5ZKXVAQU5dilOdy41BJHak+EnVC8fjJBerkKv63toCMZib0y5nKiuoVdM9Vi5UEsM
	 JndVSt2nkt2EYpw3+lhArNfAPP7aI+dDE3BL8iYl/zGMxyc4/+OXsa1VTPi8wm8m/4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcPefFPa;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AC7606A684
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 10:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2AC7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcPefFPa
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf40abf0dbso2306835e9.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 02:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713531; x=1799318331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g6iPnE3w2Q8NnH0O/U40v+MRyr97ZUmZ1XzcTQt4LQs=;
        b=LcPefFPa0v6QVUqdtaZnj+DmmmlLIFYQQ3sROjkkVfK1n+fC8+sjCczD75hlvEz7j2
         5nfeKMn1sb7m0x9Xo0J61BRa8r3pER5P3Z+JcNChMEdinDnUvIUNQUgexWAwB/KKZpSn
         o6Qbs3boioBASf8i86atikEbquED3ocvs7TaOCQ18fsl83IQNuvIH+uYgzVEBm1h3zNa
         BxIrsHY5Irfos1nN+tZp4Wmd1eaiY+hzAR0hXMY2RSrqmWkri0jo+K4cNzyCWx7N6Plf
         EcbJNw+fLUHLsUxkqvaaP6+kMJHWhwaGf8MVs795f01Rqw4SncYvjuUzd4uXPFBA4hAw
         LCcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713531; x=1799318331;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g6iPnE3w2Q8NnH0O/U40v+MRyr97ZUmZ1XzcTQt4LQs=;
        b=QENc+1F0MeTJoWHYxF9MYO4M8K/kaB1YH5Jayh07iEdhOqu91mppYOKzNybve+jrOg
         h/0sborN/v36SuQSCL+8MHNH0nRSR1ffRb+TkXJrFTr/k2ho8jhUgI7ndHy4wI/AkB0o
         nANRWYnG9sFkU1/kd4u/H+g3kTMVWggnOzB9K5B1NAd1ViT7WZPQOmiB4VFzZB/cOgOA
         fsODjYYV0E09jKyXBTUwbSUKbC6p/HnJ5+Vq0I7S3flKdM/+8ckG0opKEUzKnaBi33OQ
         RFJMc/NMbr4JEW6Ly6vwatFt0nsafpVxRzFYjc1VftgX5mlybuqlpBqqRya3L+uKUFpt
         Cwgg==
X-Gm-Message-State: AB4q+uGifqyHGeN74HGkbgUPOXGFcTD3VXddpAqbpbTCd5ZKNaXpQqIj
	QEcx/FfF7wyYRedzZ+D47gGQ7JEGKf4mq6/nIvEawH8QdfYlJeXEu53uo76nPTEt
X-Gm-Gg: AZFdTZecsjhWHkAZmJnx4jLZ8ZWOLivxYlq25fpA20tWZncVv45bp4bimjcoH2DrbSs
	iN0FzulEXtL9HpeTOStvjg32k8mwfUdeJX598FsNiWYOxl9AUvDpI8tZ/YyVUNBMEgsi3wZcE9l
	ISEGMZ41wuXneoDv25ZC/fDhwB60BZqOzo7hH4xkwY6WMuPEKt+sS0lQ1kVZ9/ZnuXdJHIRseTM
	DXK+DTzXXBvjg3VjFV7KnXZRVOTBA7wbHznrpHprqd0wW33R6ZEUDcPwLoFb43WnVU5Sne06du0
	gNRMj1vzrzND2e4xIY3XCEJl+uAf86iypu0UcMVXfV1wHIRZ4TK6HaRjmK8daXUqsVKP2veEQPr
	Y5d696625nnKyn1QMy/DIo9VvvzDLSnwOuS4IYsG/8bMYq8rsq3Zrhaw2uTidSCJiqQ7LFQpWUK
	5ZfjZn1znpULxi5suS+stWwcQHw1wm8pI4L1ATPVW/t1pY2PRm7M+SmV914ufG65xbOXjbd+MnR
	FrOdllsvVayLII9Vtug/fKGtTGeKeqQTuPnsVhKTee9cg+cTPkMHz+YnP/zDcPpKve9dvuDkQtq
	Cm6hlW6M53HSp5zM1OW3XhwPAXJ8re9yZkdbxguizROMF5+HJK8maC0GoX5t3ZQcK3Wl8O7HuCg
	=
X-Received: by 2002:a05:600c:a5a4:b0:4bd:bc2e:8baf with SMTP id 5b1f17b1804b1-4bdcf8a4196mr280767455e9.2.1798713530956;
        Thu, 31 Dec 2026 02:38:50 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b38e:bf00:260d:f00f:b858:8c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm401134555e9.1.2026.12.31.02.38.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:38:50 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 00/10] pa-tester for the periodic advertising sockets
Date: Thu, 31 Dec 2026 11:38:29 +0100
Message-ID: <20261231103839.1924720-1-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Hi Luiz,

this is the BlueZ side of the periodic advertising sockets (BTPROTO_PA)
of the kernel [1]: the emulator gets the advertiser commands of Periodic
Advertising with Responses, and pa-tester has the cases for the socket.

It is an RFC, to show how the socket is used: pa-tester needs the
kernel series, so it cannot pass in the CI before that is applied.

 - Patch 1 adds the HCI definitions.
 - Patches 2 to 7 are for the emulator.
 - Patch 8 adds the definitions of the socket.
 - Patch 9 adds pa-tester.
 - Patch 10 lets the two Read Exp Feature cases of mgmt-tester accept
   the new UUID.

Changes since v1:
 - Patch 4: the emulator accepts LE Clear Advertising Sets again while
   periodic advertising is enabled. The kernel sends it at power off
   while a BIG runs, so the power off failed, and with it the BAP cases
   of test-functional in the CI. The fix for the kernel is [2].

Tested with v9 of the kernel series, under KASAN and KCSAN: all 269
cases of pa-tester pass, as do the other testers. On the kernel of
bluetooth-next, test_bap.py of test-functional has the same three
failures with and without this series.

[1] https://lore.kernel.org/linux-bluetooth/20261230085422.1462650-1-rolandschober1968@gmail.com/
[2] https://lore.kernel.org/linux-bluetooth/20261231101345.1921816-1-rolandschober1968@gmail.com/

v1: https://lore.kernel.org/linux-bluetooth/20261230120737.1566024-1-rolandschober1968@gmail.com/

Thanks,
Roland

Roland Schober (10):
  monitor: Add PAwR HCI definitions
  emulator/btdev: Check the length of PA commands
  emulator/btdev: Keep the advertising set after a timeout
  emulator/btdev: Keep advertising sets with PA enabled
  emulator/btdev: Add PAwR advertiser
  emulator/btdev: Keep the set of a train non-legacy
  emulator/btdev: Allow disabling what is disabled
  lib: Add BTPROTO_PA and PA socket definitions
  tools: Add pa-tester
  mgmt-tester: Accept the PA Socket experimental feature

 .gitignore                |     1 +
 Makefile.am               |     3 +-
 Makefile.tools            |    11 +
 emulator/btdev.c          |   356 +-
 lib/bluetooth/bluetooth.h |     4 +
 lib/bluetooth/pa.h        |    91 +
 monitor/bt.h              |   174 +
 tools/mgmt-tester.c       |    75 +-
 tools/pa-tester.c         | 13425 ++++++++++++++++++++++++++++++++++++
 9 files changed, 14120 insertions(+), 20 deletions(-)
 create mode 100644 lib/bluetooth/pa.h
 create mode 100644 tools/pa-tester.c


base-commit: 51e6460b50d2d9f83311f35575a42f7e13787cfd
-- 
2.47.3

