Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002799;
	b=eANOEoEU5KENQxTxgxuCZR/0z8oI68GTvOyM0Z/Byjh31eAOUGZxHLN1DAmVrX0e6APN
	 bqCwujXM2BsI0mFlbQg1jy+sZ2lmXOGkQ3KeBpyzs3qmto6ZKHrZCN+t30ihE7vSxa2ts
	 GZEt1MCHdAixyQneapeMizNLSFwIaWHRcSfsNRIVzrg9RIdtfq8kOLxcj9OYotXGOmIMY
	 dKapbCxWsZv2Ox/4DjB3RJMHPa3toiry5gSERwhinKRsa39kANBmcOx0eUffgychgC9zk
	 oNXrVa3peN6xYI26qpxtpB9FuaDfLIS4lY59cKFCyNsCMOf0wPapRZI9BwAFzxsD9zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002799;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=tRuAP6CayOwSIJba+90WtWAStTU/sfKB392wpupoHrY=;
	b=kiFGWMM2Oga0K8l780saZAmaAMTGAED1c7r7ooZxVW9+Rr81Bh6jq3cXxqYaYYmi1veh
	 rsQ5cpTBLedgpKFaYuV6zwlU7oQoOEdxTNvAkcrvFDqMYNKcbTk0KEFPH79901VyJwvU6
	 5sWoVVZTi/Fef6fJzun9cXTN06qwI/e1Ku/MnOIDLW96WmiZzK4els7tc65QSY8nfGLYl
	 zpLsJuePUVZWNmLzhptL7Ml+yrufFRbN+xJdPoSyUS/uO01vHmziKHyx9wjvA1Cwm8Oal
	 Gn/wlvPPHZXyTXu/ddDo7kp9JwhRXN/DDMcebqrq9SwfIN1jDKKpO4exzXlZguFkjdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=i2labs.ca;
	spf=pass smtp.mailfrom=i2labs.ca;
	dkim=pass header.d=i2labs.ca header.i=@i2labs.ca header.a=rsa-sha256 header.s=spacemail header.b=BVqw9yGf;
	arc=none smtp.remote-ip=198.54.127.139
Received: from out-2z4y-a139.jellyfish.systems (out-2z4y-a139.jellyfish.systems [198.54.127.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2A3606A325
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC2A3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=i2labs.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=i2labs.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=i2labs.ca header.i=@i2labs.ca header.a=rsa-sha256 header.s=spacemail header.b=BVqw9yGf
Received: from G533ZW.lan (d205-250-77-214.bchsia.telus.net [205.250.77.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmD1k0KRlz8sWP;
	Fri, 11 Dec 2026 15:26:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=i2labs.ca;
	s=spacemail; t=1797002779;
	bh=tRuAP6CayOwSIJba+90WtWAStTU/sfKB392wpupoHrY=;
	h=From:To:Cc:Subject:Date:From;
	b=BVqw9yGfuc5+fftvgUqU5I0hnrEUUR1wGidOi88eT2RdPe8Y9Q55GYzm73c5Iu4J1
	 ZrcuUIPSE4Ib5GWJsrXIkw2M4vFuI7BdcrqsQewCNrAavk1LUuJglcz5jWs/j5eSqC
	 Z6VipiHmY6GYDJb0radNkSjGBLsgH3x5R0nhUBJkrXUKhnS2J643RWcmmjjIaJv2EW
	 SiGYTnz4MZpf8K30KPNMuD4q8PfT6Ljc5qPp7oIQL4hUyqse1RzSsx5FvDWeMWnqfd
	 9toHvpI53KWaeVIL8bzNlYYgpn7fbNq1GdgZKGEsIQ6slaC/PxBt52gnFzhRyxzILA
	 lNuiczcAF169w==
From: Nolan Woods <nolan@i2labs.ca>
To: linux-bluetooth@vger.kernel.org
Cc: Nolan Woods <nolan@i2labs.ca>
Subject: [PATCH BlueZ 0/4] Fix HID connections refused with "setup in progress"
Date: Fri, 11 Dec 2026 22:25:16 +0700
Message-ID: <20261211152520.12191-1-nolan@i2labs.ca>
X-Mailer: git-send-email 2.43.0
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
X-Envelope-From: nolan@i2labs.ca

The input server keeps one pending incoming HID connection per adapter
(server->confirm), and refuses every other one with "setup in progress"
while it is set. Two paths leave it set, so that no other HID device
can connect:

- Patch 1: the authorization is accepted after the input device was
  removed, e.g. by blocking the device. auth_callback() then returns
  without releasing the pending connection, which stays set until
  bluetoothd is restarted.

- Patch 2: the authorization waits for service discovery, and the
  discovery is cancelled, e.g. because the process that called Pair
  exits. The callbacks waiting for the discovery are never called, so
  the authorization is never requested. This lasts until the device
  disconnects.

Patches 3 and 4 add a functional test for each, in a new
test_input.py with a BR/EDR HID device plugin. Each test fails without
its fix and passes with it.

With patch 2, device removal also completes the waiting callbacks, with
-ECANCELED, where they were freed without being called before. For the
sixaxis callback this frees its channel instead of leaking it. The
AVRCP callback ignores the error, so it may start controller or target
setup on a session that is freed right after.

Nolan Woods (4):
  input: Fix pending connection leak in auth reply
  device: Complete svc callbacks on browse cancel
  test: functional: Cover HID auth on browse cancel
  test: functional: Cover HID auth of blocked device

 doc/functional-testing.rst    |  72 +++++++
 profiles/input/server.c       |   8 +-
 src/device.c                  |  32 +--
 test/functional/test_input.py | 360 ++++++++++++++++++++++++++++++++++
 4 files changed, 458 insertions(+), 14 deletions(-)
 create mode 100644 test/functional/test_input.py

-- 
2.43.0

