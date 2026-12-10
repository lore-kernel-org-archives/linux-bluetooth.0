Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937136;
	b=o/e+66YeD4/BigGwSRfyINdl2rvedykIe1XnPTWhkqJX39S96iLDFb+QiweoI1WXK2yb
	 cgEmjyNdt2CC9nrmtdfh3KJpp5sRvMSCgsiBnFX6fHX87Erx7pZtASNgk+ilG50P6RphP
	 90o912cYqCjFBqU3yNKoGzJg8uPYnEik+6nNitUXD0slpwqEev9HeLgIRWxI796JX26DH
	 2QZqHa2v2D+74ShXvR0h2NAqCSkv/uh40Ba1eSunz7im2HnhFcC/p1SMGQdx7XAWVmszW
	 UKGvomKhFDuIQ3aeNzTKt7PLH7P5Ahm8yemjbRaFl5I0l4/SIDVDpHFTUbDcFvji9yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r64VneWyTwUYQTYXdQ1Q8Hm4iWamVnJ7+sIMZyqR0Cg=;
	b=x0UZxuWwnRY8zMIAM9i0KZKhYXkLSLCKn7vc37OmyHBJG5jFkWTa4t0Q6+koHrDFPNAj
	 x0j+PqVdqjBAXKOmnmYMcgxR77WmL2QyEEI183q+5kLZp9nU1LusCytEfo/ZafLOKH9Iq
	 8DUyGPzKcxh6pjogAwuZGHWQGkxXtqpBaf5tZS8SHYVIvGbMo+/tt4ftyntX/0a6WFqPs
	 URL+JbD44BNrhtkboNnS3SNNbAidlBqxmtWLaV2Ou7zX7Ch5TVew497pu2HE5K+Z4Fju3
	 rZpgoNyWpnyn1wN7z9L+LvmLRMncf+LE9ZpWoE6c2+qpJRfcetCWufUq9rRGq03lVPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JsDbDzOz;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126DA606A325
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 126DA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JsDbDzOz
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f03f54a003so155475e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937135; x=1797541935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r64VneWyTwUYQTYXdQ1Q8Hm4iWamVnJ7+sIMZyqR0Cg=;
        b=JsDbDzOzKd5lVUeKMTcKh5M2aS3YEYi18vW0whjpS708CfHm6XVAW2ot5LiQkRMdN2
         nvijta0gdBGZgGximStKT7Yw5cAMu4c4OWFAFhWH99UmYrwtGXb7YI7VUTPuibEMffQi
         Tcg+e5ScTRI9vP0Gf9O8uqoLllR9Th2eVd2Oa+v0IWBR9HSDsQtGq/7t3vx6qYpsMkuC
         fH8fQfO6WQT1QK5FjR8h/UUhsdP8a61OdrE74tLhgC6T4XSVmgu8NI/iIrDIW+P3BZlH
         GrBwq9cT4VamCOMcXbGUPk6OqE5PPlVuvBKj6HWNbS3oZkJF1isqJJ+bEhOK4HDOsy4h
         vPBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937135; x=1797541935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r64VneWyTwUYQTYXdQ1Q8Hm4iWamVnJ7+sIMZyqR0Cg=;
        b=2Vemz2zRP3wdDJntEjO9I1mDqoha8z372A6MLX2ygvOvTT6LhI/CU0lxDu4YFQlFkR
         DusJ33sGIKnXS91N2Fs1apERy1cHH9R+chB4SaNxhT7fUQYtQlXpyh30r5QM979XLRZr
         lOZ8Doj+XpNX1QvLJ3wbhNkj4ipHkL/+CMUFpv3CmVyOt0WHrjHP8+9u2cMq/aForQF9
         NOZnXwsY+cOApDUISdN0tS8/F1HbhujLG0/CXfthLaFKedJTKhH2AowgL6ko01KrNYmY
         jiCtIVvaNt7IPBSS4ZbN0nPY2efkOYUorx4rRUnER63HAmj54q9nhWkrj17pn99oxYfN
         E7wA==
X-Gm-Message-State: AB4q+uHqzJG+K45WoxeYdx15cyBcTAvIDIQLb8x2x5AeAqLAWenaF0SD
	1yntlU52oV4GNZqTxuNQm2rSOJKAoYA8+EibyXxXi4Z5wqY4BMTzaEeOA41x0WS/
X-Gm-Gg: AZFdTZccuhsDsq7DX+b2UG2l7qf1JppRkIl0jR0blkeuiT5epDbssW9Mi7nXiZjHN+E
	/nUtWUPfv+W9G1xrZg/8vqHczAS5gmX2Qxae9FgGniD27MNwjargmXpFC/2XJjhmPedL4Cjuh6W
	tWzSNDWgfz63JR1lP6dBVxXTDjLA2nFqCK6807c/3pVmB2BtBVwayGY8qOWCUffV+w/f9P98s4W
	Fcv9ZC19tCoEaL1ZJ+X/2VMRWrC2s3HfN6Se+vBw5jW8RGnmzslNJaIY4aPZe8tbT9Tdf1W0Oi6
	3z2ZPUreshzQ50VmU4IssWSuiIPwwMYvC1WmYGELY9kyg4dUd81NL4SYLzL8GI3IrP3B8E1sXta
	XzxwQTVue5EGr+s6oMW+laahpaGxM8ylwgScvVz1TjVXR26HpNsScYiLubdk47dbdHWyGghlxcG
	Og5rz9PsVG1q/xF94TpGgc+bC0kBHxGj8qaQwPlsC5RLcAH/svLJ3S97Fn46EpImvd0uwNw94Lu
	uaT6sPC0TCdEK4PdpKgXOrQGIAtZYF+eIf/c5Bg4jGXeejGB3VMf0X6FZYY2C9QaKxP1F1MUzDj
	qPAWrlt2I50Nq+oLhL2HB11gDxmIecFYSiqZWkfdR01KNHNOLTAw7tCKW0+jYY/kMVBB2xFX50x
	tJIGpKgv9mjENkG2kh5+8ePnv+a6koyZv/PpYVNuYTB3/sHo1zh0KC4A=
X-Received: by 2002:a05:6122:2487:b0:5ec:c186:d22b with SMTP id 71dfb90a1353d-5f0676aed4bmr681669e0c.22.1796937134989;
        Thu, 10 Dec 2026 13:12:14 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.14
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:14 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 20/39] doc/functional-bap: Document unicast with HID test case
Date: Thu, 10 Dec 2026 16:11:28 -0500
Message-ID: <20261210211148.3821870-21-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Describe streaming to an acceptor while the initiator scans for, pairs
with and receives reports from a HoG keyboard.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 52 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 7d3bef9532a1..b355a12d38a0 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -212,6 +212,58 @@ test_bap_unicast_disconnect_initiator
 
 :Expected: As for test_bap_unicast_disconnect_acceptor.
 
+UNICAST WITH HID
+================
+
+Three hosts: an initiator streaming to an acceptor, as in `UNICAST`_,
+while it also scans for and pairs with a HoG keyboard, as in
+**functional-hog(7)**:
+
+.. code-block::
+
+	+------------------------+                 +------------------------+
+	| host0                  |      LE ACL     | host1                  |
+	| initiator, HID host    | --------------> | acceptor               |
+	| bap-source-lc3.bt      |  CIS 0, CIS 1   | bap-sink-lc3.bt        |
+	|                        | ==============> |                        |
+	|                        |                 +------------------------+
+	|                        |      LE ACL     +------------------------+
+	|                        | --------------> | host2                  |
+	|                        |   GATT (HIDS)   | HID device             |
+	|                        | <============== | hog-device.bt          |
+	+------------------------+                 +------------------------+
+
+	--> connection is initiated by      ==> data flows towards
+
+host0 runs `bluetoothd` with ``ExportClaimedServices = read-write`` in
+the ``[GATT]`` section, as for the HID host of **functional-hog(7)**.
+
+test_bap_unicast_hog
+--------------------
+
+:Setup: As above.
+
+:Steps:
+	1. Pair the initiator with the acceptor, and acquire both
+	   transports, as in test_bap_unicast_transport_acquire.
+	2. host2: start `bluetoothctl` with ``client/scripts/hog-device.bt``.
+	3. Initiator: ``scan on``, then ``pair <host2 bdaddr>`` once found,
+	   while streaming.
+	4. Initiator: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
+	5. host2: notify the keyboard reports of test_hog[no-sci].
+	6. Initiator: ``transport.show <transport>`` for both transports.
+
+:Expected:
+	1. Both transports move to ``State: active``.
+	2. ``Application registered`` on host2.
+	3. ``Pairing successful`` and ``ServicesResolved: yes``.
+	4. ``Notify started``.
+	5. Each report is notified to the initiator, in order.
+	6. Both transports are still ``State: active``.
+
+:Notes: Checks scanning, connecting a second device and HID traffic
+	run alongside an established CIS stream without disturbing it.
+
 DUPLEX UNICAST
 ==============
 
-- 
2.56.1

