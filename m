Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870110;
	b=GPvu+X0JA0L/Ill2Ua/W2lWj3qTcV9aaW6QTfweLukEr3RAwI/reIqD3auzv4EhCKA6j
	 6TBVl9NGVXWpeiP7+dYXDSeV3Cd7xncJYhkb/FlfrrjAbT844q1oLID1UqO91C7YXY+Y+
	 sJzXz1VROa5opa0b8B8CMy+4FcmcUY2r9m1YIQwp5ebWq6XUF9yRNlfaf0dkKs9gxQUBJ
	 qEKtQ10oHIzann3p5TV18RVHy1KA43umz0YDiVqn/oDEwNfJJdgGnNJ2E8cKbr5F7ggha
	 SRXsxWLHLrPKOxIqbITAhcD1xdZ26pnHf5jXWrRP8cNaNKsZSg0Jr/Ayvh70FAWh0Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870110;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z8CPHifgbrYj6tkLh25010bVskSYe89pgAlLXtXCMcA=;
	b=hHHM6J6/+QAAgI54kE1kJkKzMc+eEkKETvPvi3bsFotMSJKnjDTzaCCOKD9pKqNEDXmR
	 mXvQ8xBBgvG9mw++pdqe0zl1X/z0xuOifzeglEnjxQ5Xgu3PRVPfw96GrFwc6KcoOEm9D
	 5zXOumRj6U+2jOigf2G834Dz0nPZ5EP2Rsa4MRziDRBPSC5PfulSR8mj2+f6l0Ii716ux
	 QcvTB0Zo3KdKHes0YoZmtFuqD2PIe8YARM2x02lIX/4E+uTSKGPXeU0NNgahHphRnIj+e
	 GEdTFHYDYjuG+xfbzmqnxyGu9eL1l8dcexWQZEEzaPpNACfOFNEngOBQrT1DC2VdA+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ivEqBGUF;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE780606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 16:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE780606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ivEqBGUF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797870108;
	bh=NmHlHxD6ZkScGBBB3+zgEJW6bIgZ9it26kku/JG79hc=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=ivEqBGUF6hNyonU1w96/xE+kfBGs62Da95jk+h1045bG57ZMhj45nKf3B6ZD0AFeE
	 HVFSIzs5Us2bTPr/wk+BXyt+3XR8ZCaB5YpjQYZcZthfptl8wbMUeq+aShd0NN2KHI
	 m6Zk/4UXzhMXGmz3Fs4bkYh4gCqyYqo2nraxDu8bOHY0YZSTDVurF7rq/DOTylmn3c
	 72fdf3OHHt3PhFqmzxkdfOJ8K0yXv3iibJgbUyERwHQibfnlPqZ/c+OC99r36Ds4j2
	 FkoLMXzwbLGh6+FYIJC+I9he+3kVVS6r0hjVwmPVvFPruHsdesbDaJN2EDRNgBMJqs
	 EbWZdqrQX6Isg==
Received: from fdanis-ThinkPad-X1.. (unknown [100.64.1.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: fdanis)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2FA6D17E0406
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 17:21:48 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v9 2/5] org.bluez.Device: Make Security Level props optional
Date: Mon, 21 Dec 2026 17:21:38 +0100
Message-ID: <20261221162142.1373440-3-frederic.danis@collabora.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221162142.1373440-1-frederic.danis@collabora.com>
References: <20261221162142.1373440-1-frederic.danis@collabora.com>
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

