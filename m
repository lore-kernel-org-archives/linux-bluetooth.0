Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255819;
	b=GjFGuP9IjFWcnzP+1pHGZDNM4P3xjYCr+bWSAt5G3gL2QN4KF8JIN7EORopzTtfcZ3c9
	 Jkx1SirJeyckcMTzqsPPj1BlShvD+1udBbcb7m5UQsyf5OseXjjVgdj38q7JAHmbuEtCO
	 d0urfyhryJuNY021VyiVyXl+29WC3YbqgIijENQbcWyyH/IDvIly2VkJ4suhpmpglQ/ah
	 BuVvoXhNscHedq0YAG5Ba6/5mXZh6bP/9un5xE+PqA7bGkDVH5wht8IRcNi4SzpqI5kOO
	 NL62zOTxT/CMzYuxl1hN7mq6MlOWqPMRWjyzQJrEk04OBa1lG2tCUDrEExCiRFwLxrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255819;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=V9ug34ljG7GC1Js4HOeRpIhZbFuCBUCMpFYgOSd7Y6o=;
	b=pg2QuSbazdyWO3qPNsb8loWtbGQt2twGgEYsaPsxtXdG5dztLogJ4hDoM50k47QP/CRi
	 2UJAJqvHQGpvsps6hyII4d9RBNiMWeLQTgJNfGfnpwITzf72JCwhKZH4XINXn+EMorgRU
	 xVbOlNmM1N4Jgohu8LlUACE6VDE+2y0a4tE9E1VnCaQAw6kkajdXBkd4GWzgNWli2TJ1J
	 Typjid9ofLdMstExlvC9MiqkocruQxE5ai3ysShh2TtyWfvt/RaYsJgfWtr4WJHvmUUOU
	 hr6UaCqbtjLxktfN1FLbH3rUuxnn/IGltTeTstExUVM0G/cOLjEozvbCuX4PtEwELMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=u3l8GnjQ;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E87C606A322
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 23:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E87C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=u3l8GnjQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796255814; x=1796515014;
	bh=V9ug34ljG7GC1Js4HOeRpIhZbFuCBUCMpFYgOSd7Y6o=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=u3l8GnjQzpbyr4TXWhFz3TdOMeuuXNLC49RXnSaaB3oW/7xNB7lEOwDZGcyY7Qv2k
	 hBCBZqiSoIp2CfXfLBvx7N++0uaWuGtG0XWUx0oa7PJNIbxmO/1lOz/NrecvYGr3yz
	 x+HlQoCelyfxpzVgDhdy3mSXDFYf+r++oGR7sMzO5+ND8coUEuYIeWcu0+FcWDh0gM
	 B8qeN3BmZ+yxkZKQR03hVZZce0uG6s6SZ+vi2S2ubppNGNRqti38bW/6DJKbjGKv/I
	 M6ibUYlbCmF+FGHALK9OMG6xsve9hQ62E1ac7Ez93QyltsM5dsvAQZX/dg6dI9XPnT
	 BbRKwx3g1uRkw==
Date: Wed, 02 Dec 2026 23:56:50 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com
Subject: [RFC PATCH 0/2] Bluetooth: LE connection event length requests
Message-ID: <20261202235641.3242127-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 63e6f20353b11921085e4cc09b123c770a6c1c9a
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Expose connection-wide advisory CE length hints to connected Central LE
sockets so ASHA can request event time and wait for setup before START.
First correct synchronous LE update completion matching and error reporting=
.
No controller-specific defaults or connection interval changes are added.

The hints are in 0.625 ms units and can be ignored by the controller.
The API uses shared last-writer state, not per-socket reservations. Option =
23
is provisional. The getter returns native-endian u16 min/max hints and an
optional s32 completion status; its full result is eight bytes.

AI assistance: Codex (GPT-6).

Base: bluetooth-next 7a1a7a5baa1e0f84d0568fc999421ee7dcbccaf5.
This is a first public kernel CE RFC; local candidate numbers are not
previous public versions. No kernel CE Message-ID is verified.

BlueZ companion, already archived:
https://lore.kernel.org/linux-bluetooth/20261202160403.226082-1-cochcoder@p=
roton.me/

Offline validation: four W=3D1 objects; GCC/Clang source-extracted LE dispa=
tch
and CE queue tests; getter lengths 0..16 and baseline/negative controls.
The exact source has no hardware, PTS or running-kernel lockdep result.
Older integrated N8/MT7922 trials do not establish general controller suppo=
rt.

