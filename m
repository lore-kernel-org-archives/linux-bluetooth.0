Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138937;
	b=khq4q2k4JfpuKJYQ1ZYzPRjtryfrvX6P5lBs79d2hwgWKMCAUq34w5iE2J4m1mh6kPUA
	 EtrnOmrik9G3O2TUSr8WPonH/JopwxEACzZ1/wzIMWGNa3E3n0MM4PG684iIMzb9yTPAz
	 Whgf0nSvVPZgg9j9rBTU88NX2rUeSPMaQslXuVZRNMqYFdSsas7aG0HIC+WU9ZBHGtSTj
	 1yCnXW4cSEoaA2JpOPTOF/sbomMRl5wSRUeDnWrlGOV8YxjbC++T6rlyERaT25+PBwmmp
	 ODVUeurZhpqQSryAQTMvy5vybm8kV635pNnTUx+mOwEL/aZrCrUe+vAZX9iWCBVQ1Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nHtY5blApUvB9EYfLBb1NQHvODhU9oChsyrmjR1snfs=;
	b=Ag+0c+9zfV6bxGZQHXJvsqiPADJ5BaU7zIZXsuE9/3G2ctJgk9MpXl8+E/c8TsbOxaf2
	 M1jDUyJ/dsDNA6Xsx1IubLsSL++OyF+iig+dJCWeCIc3TtW0OjSQWKZlPHPZ9xTeF1XWJ
	 EYFHnu2401/laU9Zb0209+i25NRj3R3e4E5Hug+bn09R9/kNMoFkQ1SFxaPJf0zFc6U7+
	 qcYkkZX+uDQFaSbZGdP4Qzhbxmc0wKUYTW5YGRDxG2AWQYUJuel4t39O7lWWJN+3O3csg
	 HtfHLO+sEAnNwRV/n/LBj3aqMnVOYTi8HWrx+Rqwg+QfdLWgp3PYceLCodHCvpJr02w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T/i2Ml3G";
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0C0606A33C
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 15:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0C0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/i2Ml3G
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so3375075241.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 07:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138936; x=1796743736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nHtY5blApUvB9EYfLBb1NQHvODhU9oChsyrmjR1snfs=;
        b=T/i2Ml3GqO8iJx9mLCCjd1SU6FUsPcutgP7Lh7iktLwUaLWjdWF9pbUXhUEQAdRHhl
         vb2VtsmT5wYnPULfXKSZ/xOfqlAAbYqxuB9mchUAbtCgYWVu+hz+fKL2k9FGzYgaqwot
         NuV0Yt+3qukFXv7Q6GvVW+wLHV9cQl9LwkuJQFO2eO6rjUgYT0gwMK+kK6jUCKzy4bNc
         4AGF0/gHtpHxz9ongILVw0JNvicnBNQ5dzBuusHYbe/FuIfeESNedunGSu1thBfnyTFV
         pR75B422IANpbPUdYPDbyZQUrlFD8b9T52ezHHAenAyHbsIRBzv/1+AYF5e/S5QNCmRH
         2ytA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138936; x=1796743736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nHtY5blApUvB9EYfLBb1NQHvODhU9oChsyrmjR1snfs=;
        b=0DjD5f6dbWMsaLWzlS5TLSV0lReDu7xGdXkLQ0D6ykTWUbRPdUWaajqCbNXTxkDYh+
         qil0NuNY4CKk6zwA1HeHFlG4ukvGtPh4hmRo5j3RWUd4Ud57rFOI9Z9zYPN+C3e5V0hn
         CFscflAbKiWPjX1m8oXQhHiZxUJsPts8yTQ+ZmDINfSOwew2VuezewJEv/Xiiu8y6uUD
         iaApdNcWTi1a2cTp7F//k1D5f1oLV+x0ie9tRugUjdUKl+5NhkCa8o0VxkZk74Ux0bXD
         vk4saCeIkROT9PaB4b/bKmM9Zm09IaagdUwGeVleZxH2yKE3leqjnVOxpqQx7zNv1qPC
         9QdQ==
X-Gm-Message-State: APuU4Z9uE32uXZgYp1YytkV1vkWE2ZPAbxX6/4udt/LTj7IY9wU3cUKM
	qPJroU8ubXQd1+3pQCxJzYFEyOu6aGjXNN2HMYn3+aAuniuKZ3jx/fb5bN9CygQ34yU=
X-Gm-Gg: AZFdTZfdF0MICuWpvJcLD8EkJKSeRIUNdSzbOz0p5VDmEKWbH6ImSgR7dlXn5AOXatz
	qkEGMfTxmI9ZXbJtfuIAP/gkGxpJRsqlVFGCLYL4YfDGth1C/g+2kcfpRh5+p88Fkgx177wg/5z
	clAz9JhB1VMwFKJAz8Y8vnQKxYLK7wmx7gKPaigffGrw5sJf5Tv57QSaApVKMV/AdJl3CXiFGgV
	xxpjcRiExUJgXGo/x9fsh2N3hYCRQOmWe/HElCBqsx95VA7Xqf/7e5B+CbYCAq2xfdGu9sMtnbI
	u1b7FbUD+Lgm3FPL6VDjg0+OLiJF9aeCxdIVgOHZ0t4ktMoB/3+GYqT1480AO5Dcap0oegPEE/W
	4UZqwJC6cSlcv5rwxtZOKlTgPsSM3s56kvvuaGQ9jjYXHmAm95xbcRGeJ3KyR0MdhV+RvP+e5gN
	rbCovR+8/WxuR6K/Xab9HFYVXB7ePyLElGLZ+Wh05F406o7SWKOEAhFeQWllkqdPnn8SExs7Fb+
	3x8Il9/YDXTV1uSIWqRW+ZOkkx4SBEj4DCJaGjntwRpPN4Af6YgZzV+LMnqT8ssM1t8Zv9JOBx4
	KehfJmk5wXOL7S7EzQMmWeUHkdf6910v3MW0aCTkYDPne3gqyhHSlkzvxVq3frD+zuBG2JGPDFe
	qgT/+1EKUDxLK2Hosxas1CXY8rZZYLv9xMVdmNjRsph7tkaobQN7PTD7Bk4yr0sG1TyPNAmJM75
	Ak9YWQXjxfMbmInXIjDK4Fv+4O
X-Received: by 2002:a05:6122:4d0e:b0:5c9:a60d:3279 with SMTP id 71dfb90a1353d-5ee8aeefaf5mr23224786e0c.13.1796138936408;
        Tue, 01 Dec 2026 07:28:56 -0800 (PST)
Received: from lvondent-mobl5.taila91cb8.ts.net ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6df8a29csm37603297241.5.2026.12.01.07.28.55
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:28:56 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v11 1/6] Bluetooth: hci_event: Disconnect if the encryption key size is not valid
Date: Tue,  1 Dec 2026 10:28:48 -0500
Message-ID: <20261201152853.1118148-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201152853.1118148-1-luiz.dentz@gmail.com>
References: <20261201152853.1118148-1-luiz.dentz@gmail.com>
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

When the encryption key size can't be read, or is smaller than the
minimum, hci_conn_enc_key_size_set() clears the encryption flags,
downgrades the security level and notifies the upper layers with an
error, but unlike hci_change_encrypt() when the encryption fails it
doesn't disconnect the link.

The channels that were already established are not closed by the
upper layers for a status other than success, so they stay open over
a link that is not encrypted anymore.

Fix this by disconnecting the link with HCI_ERROR_AUTH_FAILURE, as
hci_change_encrypt() does, after notifying the upper layers.

Fixes: 04a342cc49a8 ("Bluetooth: Add more enc key size check")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/hci_event.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index a9b6a6ccaa03..7f86b71a3f80 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -782,6 +782,14 @@ static u8 hci_conn_enc_key_size_set(struct hci_dev *hdev, struct hci_conn *conn,
 
 	hci_encrypt_cfm(conn, status);
 
+	/* The link was reported as encrypted but it can't be used if the key
+	 * size couldn't be read or is too small, so disconnect it as
+	 * hci_change_encrypt() does when the encryption fails, now that the
+	 * upper layers have been notified so they can cleanup.
+	 */
+	if (status && conn->state == BT_CONNECTED)
+		hci_disconnect(conn, HCI_ERROR_AUTH_FAILURE);
+
 	/* mgmt_security_level_changed() only reports the change for
 	 * connections already announced to userspace (it checks
 	 * HCI_CONN_MGMT_CONNECTED itself); otherwise it is a no-op here and
-- 
2.56.0

