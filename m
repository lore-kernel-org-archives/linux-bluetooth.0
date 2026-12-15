Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319744;
	b=l4IQnQK2jI4Uc1t+LI1tyUBAVIMi/i1Tt1Mo8MJDV2q8MkV2kTapPaqAn71XzIneSp3p
	 qnd1um9DQ3RLaoFOyokB8ni/D4zMIZLuG39+R6MIxuxC0xQ0I4xuAdfeaW1UhlQXJvo5/
	 BAdeCoqZPm6HwwmDNp/f6sDMMxy4X5fbaCt1QjnSok0OFabDNc5+IXse8Udp8pAKd2Wfi
	 650THnMA5PwZC3cuVfzk/ayto3+9/SLn5qyv1Z4Mf54WNu9LXhNYS64SG/c7iTDhIBI2R
	 C/5T9aGgjeoXSe7vKMTTeNVAtY0C8p1LP2yjMVAnDT2O3ZOH6vbvldWH8T6ZIYDbsHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319744;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z8CPHifgbrYj6tkLh25010bVskSYe89pgAlLXtXCMcA=;
	b=sY1j+MUVB9DewKk4qteEbmlkk/j6DWmRFlPzvqq/qjF6qwhaMqvNwzqmvXNuqow7eWBF
	 Z3SFd84z8QYas1YMwyunb/qazTUFzBye9ec8Qmi4Po44+zBnukLhAwCmJr6GGmEGY8Ge4
	 /EOdYw1eYdCgCiT1/4TFG+VvNZUCRF99pZCm2wUr5fm/Mv+Yb0zoXRglj64ZqAA7Wk4uc
	 wI0trDxNk3Opb9wi/+JJ6XAdY3vA8wMHezMpPzVkH3/OUbF/C5V9PkV3hD3Mp+wu5l+Pw
	 nHp7NAZM1K2p0Lhy8yYdgnO4sCdC0wCq62v0/n3HyQUnjs/Gq7Qh+nOSsBlRl3sRGnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XhmOjShc;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5064B606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 07:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5064B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XhmOjShc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797319741;
	bh=NmHlHxD6ZkScGBBB3+zgEJW6bIgZ9it26kku/JG79hc=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=XhmOjShcYrTZy3aKP/MPzrVe8Nl0wCDt4x8vFOvE8UCecJEj650m7kGsz7UqaimOn
	 hohk/Zegtqn8IbvF5ObTEkT3jzPkjmWKL0OgOJSUnikG6vkjEeqHUDFQh9aDslCn7C
	 XOCAVdhVNBhzghzVcqsYeJKj6xDY1gTnpmyURSCjuzSh5QYafVnCVBaccYbS0ItHms
	 ctDpjktx0CIyaBEC3WE2+pX2eL731soeVVZjLw3XVBBUqSgCQ4gieW1bh8AfvLaJou
	 Ab088FuU4ra5HQGBV3RmWJbpzVoTwTDH/GwTqaLVtMP9EEa/r0aMwc2kVpgj9iEeiL
	 j16CAWsSpblQA==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 845CB17E0371
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:29:01 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v8 2/5] org.bluez.Device: Make Security Level props optional
Date: Tue, 15 Dec 2026 08:28:46 +0100
Message-ID: <20261215072849.2932468-3-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215072849.2932468-1-frederic.danis@collabora.com>
References: <20261215072849.2932468-1-frederic.danis@collabora.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The SecurityLevel and EncryptionType properties are available only
when kernel supports MGMT_EV_SECURITY_LEVEL_CHANGED events.
---
 doc/org.bluez.Device.rst | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/org.bluez.Device.rst b/doc/org.bluez.Device.rst
index f3e4bfa4a..6a433024e 100644
--- a/doc/org.bluez.Device.rst
+++ b/doc/org.bluez.Device.rst
@@ -490,8 +490,8 @@ Examples:
 
 :bluetoothctl: > bearer <dev> [last-seen/bredr/le]
 
-byte SecurityLevel [readonly, experimental]
-```````````````````````````````````````````
+byte SecurityLevel [readonly, optional, experimental]
+`````````````````````````````````````````````````````
 Indicate the Security Level of a connection.
 
 Possible values:
@@ -511,8 +511,8 @@ Possible values:
 :4:
 	FIPS authenticated pairing with encryption
 
-byte EncryptionType [readonly, experimental]
-````````````````````````````````````````````
+byte EncryptionType [readonly, optional, experimental]
+``````````````````````````````````````````````````````
 Indicate the Encryption type in use for a connection.
 
 Possible values:
-- 
2.43.0

