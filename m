Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138403;
	b=Qgj2gg7nTrmGI6C6en/WgRDuaVlcG23UNYJUN5g7pyKz3g22wLxYvTTBnEYmQsyRf1rl
	 gXoMQLN+Cdvcp7N+D99bDvMB2RYcgcG8mzhHZIgw5kp9goKS0eZ7lIIK3Ionjb3nYXak2
	 k0IXLkqzVcJbZmSbhnYGPYrLl1dKM+TXva/0Ht1sIEefsMs0RIewS2yqTfkumc60D2a9g
	 JmmANbZP+2+X1ylz58ftfSlBpoOlitB5dl1RCVkEXCm6xZ+nVlndNmglq+DIXjUIL7Rof
	 bzn/4fZ9ev5Ur+LUhoMkqcCH4F+W9+1VvH3PCs6cJAXbwq6B5c3hP8RWqGY3z8B3VRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nHtY5blApUvB9EYfLBb1NQHvODhU9oChsyrmjR1snfs=;
	b=2m+wWuCj/pSL6PuPq+4JRLlRMcjdWSEi9I82K7ZMEngCMczU0gRyXNEDa+6Wq1x8Umxz
	 2HFYBA5b3md3L6W3wqxiUR2/yJkH17nerU/lzyxAuXF2s9NZTyZ27u2l6FgrSjsL40Up0
	 EX70esNHo8ZuwuEB+t8Ki6TJdgd8Rt3cnHN4NvHRbtYTmOK7CjWpHIWeEha1x+5yy7cbc
	 gPQGFNnLY5x/MTvFRl/eO1YebnSYm6SaJTz6+DZ2ur2kTOSki/12G51VWog0vYpBl2gVs
	 AF6sNst5/Hz+SuQZWOwL3cdL8xc8cNFmDqNlYSZn1+pyGss7v2sqlebt2zWZtrWKIWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCSXPEQ7;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1001606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 15:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1001606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCSXPEQ7
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7d65662077cso5770220137.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 07:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138402; x=1796743202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nHtY5blApUvB9EYfLBb1NQHvODhU9oChsyrmjR1snfs=;
        b=HCSXPEQ7+UyempmtZp5+Gw2SOwE8JvGGxwZYwEch/Cmr07T7BQjdvmHL6RInCemAOQ
         hTLwXCadO6fFN0R+YgQ2/E1Uj8AD1odtSOw0m6N1Kt2DzG6k0bGbR7F4LvUOTTEvRKqR
         o5ONv+IzNDS1EwPnMGSn3OHvOwc+j+bDIYK47RVmwBPZ0hpPjZdcIphB5Z24+u+JVOG7
         l+up1uBp9OQxmb8tlK22g2jUSLsB0j5w+3mW964juxc8kE/LBV4wnbaHahxV10kqcBoP
         Fy+QekotCljyDqXGXWNjF47Qo7bRPq2fM4zjqskDbos+k2qN5jmrbGPSCJsanvCRitNG
         isEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138402; x=1796743202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nHtY5blApUvB9EYfLBb1NQHvODhU9oChsyrmjR1snfs=;
        b=puTt0hufK+A3tpxA8iWoSVemi0pxmY+0teE4zKroN5s6a/OOF1wff0rPP7DnwEoKtz
         +dy4+X2n2lAgT0PN60mAQ3MY3XZ2Ob7I99dPQ/RRPqmQgHTdKIJ12zOvbbPheasSKwGJ
         C7YPM3CZyY5bTa90cHA9yCXTjWLP51wq5NNTKLY5pxPqKN/rF825+TUXTdLa05EJ+GYY
         b+pn6GPgFV97aSfGd2eExUSMKGvOIR7WOuMTqMD5QPZ6cARvbvV1dP8u6b7eyWSPoOlc
         KsCcVuilHtjRJJKHn4V+7bqCcskltp7LWLa/ZXWebImWjpRsTBvU/el/5ywtMRHanABx
         AbuA==
X-Gm-Message-State: APuU4Z8/5PVB39GxjeA8bCiA/7kearp9bxFel2FfLnucq+Whccd57pto
	NE15AInToEdduSoYL0K1CURe27Uv6REf2bBpdDnA6xTm1otbyaZECsUEkjcWZw78Fy0=
X-Gm-Gg: AZFdTZdJyPWDMSv2V12kn4H5+I1WCUITGqz+fFFOaijuDrcWTF68dsIgzPymzC2dEyk
	KoA/zFX21Y3/mRXMA8/8iRZ/qH+mgKw0HHPXuRS+nRK5bBloU17cm85UqyOevXuRGhCARVOcXUZ
	t48jcnBL/18AWISH/63gpsqLorsL6pbQEnseNb3Sxbd7bFsG0qJMpCnFr13QNFmjru2rOU5rzN2
	NCwR+g8n6INl4X52PgrMYRxMEehdmsp81aKxPY0CElrS5ZYfblTEd9yYkqGxrhAY4VuzHRYZFpd
	rbCVjSnL1QhV3uP27StKuiodQCw8+nlg5WEBk7XZOCjHOju85C95JNpxaZmtatzCWzmBeebPQif
	JEPWAThMFkOn2eALpBn+9TMzXAnyhRTKx+oFGRXd4WFtmW3Ms+jbwsRsLeJuKMINUvRyRb20mJL
	iLV2hBRF/x8KyHYEZSwV0unLGadqYex5m1Dmli5LvgF5QoN7YVow6L7CaFCCKnxdzZism/0iWkr
	gDpL+W1qpoO41TDvLHxUGh7gard7pq7qaFPLmVXfLDLbTEGbE2mpcxf6iIjPv8nJfGHgGBE18tk
	XdMB3CJziFhRAujBSUzOAlFxLJIHktyV/3Xfy45AtAwmmB/tw7uS5Y42Ix6rT7m8aLvL0ScOHAc
	A4f9Q5zvXKZVAXAjv/8FsqKaSAgvACU6wgo9KVmq/YsBgB744vyJKukq/Fpv9ud+ExDSi4pnaZt
	cq63g=
X-Received: by 2002:a05:6102:4245:b0:7ab:af4a:f2f3 with SMTP id ada2fe7eead31-7d739628997mr25966835137.26.1796138401709;
        Tue, 01 Dec 2026 07:20:01 -0800 (PST)
Received: from lvondent-mobl5.taila91cb8.ts.net ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7b12eb7sm38796000137.0.2026.12.01.07.20.00
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:20:01 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v10 1/6] Bluetooth: hci_event: Disconnect if the encryption key size is not valid
Date: Tue,  1 Dec 2026 10:19:53 -0500
Message-ID: <20261201151958.1111284-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201151958.1111284-1-luiz.dentz@gmail.com>
References: <20261201151958.1111284-1-luiz.dentz@gmail.com>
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

