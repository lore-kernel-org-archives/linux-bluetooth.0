Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625206;
	b=wXRR3MK4HlrP8s1fy3SwVQLx41mv93OiCYlhyXJI352p9Ip/KrXow7uZHhbZkK3/CEN8
	 qjlIrGQE2xPRKnUI+OcieYnwrR8y1IARr8lJ2laHPhlkH7RxnwY6Qn5B9rzrIHEy945Bh
	 d3ad55P/Yo8euAZpOOH2S0TdnDoMVGLfOwu2Zr2RE3cDqLBoK5mbLwD7KafaohTgZoqCR
	 XOEuAy4DU3yrGEiEUAXw5P6rhySEbK3YUEzgS/OZv0MyiAiMn/1Oz5aLJiWpZdggHFMmB
	 8CpjA34ewbOT7pS9yJGBsAwxYlEBcj99UTz3R5kOp+jRwF9EKccVwetwK51PkZLF0vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nv7ZQNBK3Xm4vivkz7tbIr1WSSAKBmftSmlsTG1CuW0=;
	b=eXYeeGmt48sllgxaA2+ceH4ywiBfnURT11oHawLgnDpDyfr+34PKDAmYYoQqV+38l3gM
	 EboCPLoLYl4G3exIbajOcpI4MB9nHqgqI5hFtzXhUccJYnoaluide9jPiTvrQZ2CGXprK
	 vkenT7zFDSfEjeLf+p9s0wk9RmyKB7O8tVZabHRIw0Qi4MQTFIkJAHLdYcOvR8EoW88RR
	 lM3JdGyxw81uR5mX3qZcClfRAlxLM4xRickc/y1vYFMGt7pOlQMWA5icefPKDa4OU1Uvu
	 klFZc3CUZ/gYV4ATIPvpwHmYDvVXaidD9yAlVL2Y1cizQ7k/suELv4cA10WMNr1H4FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAY6fE8c;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E445606A333
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 20:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E445606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAY6fE8c
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so742096f8f.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 12:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625205; x=1798230005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nv7ZQNBK3Xm4vivkz7tbIr1WSSAKBmftSmlsTG1CuW0=;
        b=oAY6fE8cBqZE4LCF73X9WWThy0S0rB78pUiRe/esh7S6UDI6FBidzYqOFJKX2/qmBi
         QjiyCUj0GMCO1CsnShy9MM0ieu6RGUtL36PrRtV0/rw8G3FGecyJi9+KfPVVbbf1cqbx
         QkCxJJBbMMUvjlnS82YJW+dIXC8laUcyrbIWrsqrNFOZqp1Y7fP/s26VRt16d7N6MwQv
         FHzvey3YX1ZOY4DG28Pq5pIRGbGOg20YBF0kW/pbCgHfA+L5OKVJ2HJZ42o8w8u2dezV
         4brygTZLYeTDEDY11ncUHLiJ9yAXo7YWQod095fmhGETUpZ08N1b4WfVW0XoklekqTro
         bTaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625205; x=1798230005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nv7ZQNBK3Xm4vivkz7tbIr1WSSAKBmftSmlsTG1CuW0=;
        b=upKPayYO8eJ/IVoaanHYUzs+yeatUGU/mjAJzeTqfGOC6o2OqNsc5vxIAVZHowBtGS
         bAO1zDOjzmWSP5EqbrnU+JuiVy+jUzqNnx9YtJojIC/e+iOdsDCGli2MM4UPqFzp7ypG
         ATUV8FOiipSx2xvGQ2enG3t3gwi56Af2ux1zQ2EWTDEeOobD9JwxfOkKwC0mKnYOBTHj
         qQYfeszT1jgD7qazOrGAGaFX7nB/x8seDgcdCQBa6RgvqGPv+u5MZTsXJxyhytAGesgF
         VB6JRw3F+f35lOg9pVne2k437vMiX9K6vcPIa1/jQOiR3hrhu7VTMaoWWMukI+4AmkQl
         NDJg==
X-Forwarded-Encrypted: i=1; AL+hErHRt0IETl3PNLo21ykugswgi5g+pAKQ3vrjxYIevuAkf8rLd5qS8IbvqRQ35EW4SFmiUgG3WZq/NEN9CbERwUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgOBRvxq2vqmzKHOA6Bjz6AZM4R8ZmbkiRq0rame/SPClBfvR9
	wSz7XLO5gzQ8iv+zK8EP0KCiXrLmgHKOuvr6OhUP3mXirhraN/wLYhdO
X-Gm-Gg: AZFdTZe0mvebURVd2CWN09XI+SKldyMXd/Z7RiJhiBn1VgvF5wkC9uc2txJvYUszPFD
	egf07csUa3J07I5+Dz9YXsuX0fjFcE4jzUxwmN/v8eDnxBtLVHk4h1Bp3ndYESoq4dKJM6QM2o8
	b4GVoa00mOliRBWJFLPJfZC7m2P3yXgOq7FOEM7SI/iIEEE44e/uMfsMF3QbcbST77xEgzP2T3V
	YOkuLE973+9qcOcNtObBiMQveXcgzAUJxz4lRbKkQEHhSI7Xgo961nJMIcnXTHA+JWXNgdflK6m
	THmR+ic3+rvofXPx0phrO/W+DUio+4lw2DPtuX0oCuX3RfDzds/VlfHgQ6uqDX++OVStb5SpMhW
	wIXSiH1KyGFoeHzfOweQFaTE+iH6Rp657WakeRrsd5bcNUD+J+NE7QjYOOkQAZlgpOuA+bxX/WO
	/FfJ7qeG0Sfyd6f4sX0jduLPYDIkLuixGdoYG6nJczTbx0xbJR2FMJBmr7UTifIswc5WghsaYgv
	pq9vv+C+AiTozKnX7/eWXR1h6Gzi09TTWkKDfsmBvVWcvkgH6QEg6O2i6SAz3q1yuLLNR/jpXfM
	wxS4z5n5IixYSxQCk+lKUAig7eiSJq8LIPL4LFRDx91HP0xSjxL5BiSby0cGjF+3til4H2UOPAS
	YPPwN5vlORwuaXTbx
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr12203232f8f.30.1797625204491;
        Fri, 18 Dec 2026 12:20:04 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:20:04 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next v2 5/5] Bluetooth: hci_core: Use skb_pull_linear_obj() for data headers
Date: Fri, 18 Dec 2026 20:19:27 +0000
Message-ID: <20261218201927.1956829-6-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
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

The ACL, SCO and ISO receive handlers all pass sizeof(*hdr) to
skb_pull_data() and assign the result to hdr. Use the typed helper
to couple the size of the pull to the type of the returned pointer.
Keep the existing handling of short packets in each path.

OpenAI Codex selected these three Bluetooth callers and drafted the
changes and changelog.

Suggested-by: Kees Cook <kees@kernel.org>
Link: https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org/
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/bluetooth/hci_core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9a..3c5516fdd 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -4086,7 +4086,7 @@ static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_linear_obj(skb, *hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "ACL packet too small");
 		kfree_skb(skb);
@@ -4118,7 +4118,7 @@ static void hci_scodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_linear_obj(skb, *hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "SCO packet too small");
 		kfree_skb(skb);
@@ -4151,7 +4151,7 @@ static void hci_isodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_linear_obj(skb, *hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "ISO packet too small");
 		kfree_skb(skb);
-- 
2.53.0

