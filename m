Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895044;
	b=fsbgt9FTp/+CGih5ZwbO1fQk0n8BucWGnyRr9104wib9hC7QoOvkusnAqTrVPz9oO0fP
	 zRZ6sIB3tZfo/X5wlYsKJKwYAjLrp6rTEY83+nkLXYEcdCT4Dd5u34h/tZu0RsEY5R8xl
	 qYeOOhIwMTF1dSU6KfqaSB43O7b9xSuNecthBV8jUecV/TPKs3xOXVLtDwd9pMoEy1D3s
	 beZ4hedMlZw3AiR7gpcQzNgRn5hdi6P7zDxKIAwEz73zjXD62AhaLtLYwWMCfDY/SwqdH
	 9qqicygO+B/J9juG+lEVMsDFF9HvBrxvAvzRmJ/Fz0mPPYaJVDUuDEmH4bcDO5uzVNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895044;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z8CPHifgbrYj6tkLh25010bVskSYe89pgAlLXtXCMcA=;
	b=MoOZIohNCCnalwEzwiUXEnTb5jv9hdDmAVH/3m+oVe5cwYNcJTGIKT2eSvqIr8bKkp6+
	 cjV5Gts7VVNzRqRYR7XLmLIFUuL2TvwgjkilJYqQ5hxuRjX9OsJOcZh47OHDIN9GOSLuL
	 9LoteA3RWY968SK2Qsv0LMmTgQWtBN5pYx9XFkU6+CZDRI27tNUh1f2y9z3/aTrUmwx1v
	 Qau5FgEvTPGXK+JHQJwDGl0Q+Lho0OUmnQPFuBNmNkWUDJ7nH9WbEmDe/rnGBjdOTJfod
	 GoAbapBT+JrwhLDZ91hpy8wq9R0OHDXPbSzEe4LoY5hASKhplXhDhsBkGR40BWVNtxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZLgyF2+7;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A19C606A325
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A19C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZLgyF2+7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796895042;
	bh=NmHlHxD6ZkScGBBB3+zgEJW6bIgZ9it26kku/JG79hc=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=ZLgyF2+7NVhJN6y5wqXK0s5D49Z9o5aXVAajjx+srnZS+hnNv/V+lO42xWctvEQDq
	 1mswQ9UFbT754kPrMKawHHTdyG9gfVdNwLr1kfB2cP14HMpNys6+LOtne4T2KdooKs
	 GeROsaF/sHBMnXIDQepENjN0Wre2nbWL2YX6bX/c78KtGiFmLYiDRH5zKjHDN2DzBn
	 Uy5TEX7FldEob/JSzRQj584/me0oJTh6n/rDIdT9uxswb5Coj/GTXle9kKeaDZlayG
	 AXI3ZqzPyfc3go7nbNuCuMVKS+8wfDKLv9gqmv9+oueKVjOoqt+xcRUBXV1+DbIcQA
	 IfzrRMvivzIrA==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B03C417E0223
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:30:42 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v7 2/5] org.bluez.Device: Make Security Level props optional
Date: Thu, 10 Dec 2026 10:30:33 +0100
Message-ID: <20261210093036.2403214-3-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210093036.2403214-1-frederic.danis@collabora.com>
References: <20261210093036.2403214-1-frederic.danis@collabora.com>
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

