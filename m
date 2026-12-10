Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921418;
	b=f7L82uXsFe6KZesoOLbwG+MexPtYei7VXbTf23U/Un7n6zSWncVtUX0bLhC9h8mSWAiF
	 4i3JeQXQqGcgwmWzUtRt0b013Cyp0BpTBCpNJgtMu5WL/bOUcrqrF+ToDvlYpj5MEakK+
	 DpF/TNhLqr6pKtAhsjkdMaiPlMNd/8L2X/upN4IzpQ0dvunkU/4bXgmDdmvK7PVppeKMF
	 G83D1cEPaKc8uBKBZDEEfpckwPE65jHmcV/pMYH/bo5yAjsptdIqc3s3wUaKrW0DY7647
	 OyCtpogotbUgPPUaSp7Hp3ADYgH5tfIfP3udYV2sSqLhZh32q5AU660aff40kevZO+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
	b=olKM5qRlU7BmOOXq7JS+6Jh5LIWz9AtqVJUQbEOOU5puDbsk48D/xvfBVHaxMLW6WXMw
	 E3kRFRzEYZlHI/w6v4FonQ1C/bSga6aC76CueG5H7rZPUbms2AMsn2mDbdOkT8yesaIyt
	 2fDCrhYHN4gL5vxlD2aId7FDsUEK7qjM9Ld8I5nbFrRv+mQEV8g8dYjofGk28Wxk89/ym
	 ArAzNfJfkovz8DKzIJ8zTWmyx3BESkTpxt5D6J0CfWROJ4IVKKklFPhWmDBf3I7OcIzQw
	 RiDYD5+RIL26xs0T/rTFs+LUWjraSzvVBPm+mJnCGyamZsvKcXJ0QLebHhrpD+vJdsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIiui9fF;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC00606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC00606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIiui9fF
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9906870a9baso1056497241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921417; x=1797526217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
        b=YIiui9fFrGEoWUqDrlkKqWa5Rk5qt9MQCl6CRAADMPOjtuhGgGpGf+dZO5zu6H4VfL
         5ONygToSjXRKQSwQKA2KMTkOLlvsZz341T7Mg37cDmwkaOMmMcFXJNA5F9+H2kNvexNK
         CYjzZmklqB6e0QC3FXyNcJuu7IeNwODeWx/fSKfs6Au+5UNb1DmVmMuYUfR+ZUm2565k
         FO6PFWnDbU7bn1Vf8KwUDki9pEbzpdHy7hQMgrxKZ/YyX6uq7C2VOfvEVSaa8k19usia
         egaXPz5shTO5tyu5ehGh+Or9XnAbtlwHUfzcIbm7MI6e36Qi5A4fEUQ0eF1G4Mj+kQxn
         wvvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921417; x=1797526217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
        b=mi+Mk7z8ppOEd2BSKGhrLEICzKSY53pKYIhJsXhJM4ARv+VHGLPTU1emEJZVmxOOxk
         SUi9ToQ8amH8VYsm0DVKlLQiCIyeHn0jkcnk190XHP1dP0K/U9OWVHioJ+DEXOQKUwzQ
         TYVxe1gQOOocpkK4v3f3GASwn2oh5hum4Qt9Ofut4gwQ1hx9OHznC+7DgqwYVfYBTppK
         Qpg7airuDff4RetLRjtSWRm2gGTzA89STzkqRKC9WUgC4mexowcGBVCR1xF1fzwDJVJW
         uIj3uA1JbvkFtrek7Xu2KFeTHSdkCilwIHoPDK78xMBTxkujiM1UVwH7505D945cEYI1
         tCdA==
X-Gm-Message-State: AB4q+uG9zFaVpqYQJAfQ2eUW5FrkA18RiZwQQr3whTZhrzKX5klwTqPG
	SK3wzWgoX+mK9tZ3fdtwBzLzpD+GWOgVpv/qQG3Wn4g5r6B+U+RODLQVh4OWK/1B
X-Gm-Gg: AZFdTZc7pbXwBCASULKryhS/zF3YUcP62AmwmGXPR1K0c+dKJZ6JfXmwRzTvMB5oWym
	MXuQCYcuzLNnBA7IyvqVHaW9LNJ1x5UZBf6Htc8cwyhP3tPMUKMLSli4GcV/BqqRM+UHJf4E1ez
	8ycDhoqj2WPmTNlAWHm+SOHahMEAc0eaHGiOPMRWgG3MORI6YUfRdErLdjKq2ZNMMM3KLFoqq5t
	zvGKW5Xrox3DGP2kUDp7lmEpYX0Rl0Oe0xs513NVsrVkJdj61FvimQBW1JrpZx/sCfSmB4Zsdh3
	rfAAXcZ93jBrw7xRnm1VXOWjNNVqBMT2jynXUjR+BtAC9qD7DD+d43enOQrG0VOmK0ADfskyua9
	cmgm6mCVHDl+YeRnqJOw+SuqP/FECBIMxIvYxce1KKQERvOwZA+nSN3Fj9HYt6olYN15jQvtZ/A
	7ZgPufVQmxLLpwAPZhkoulR1orFBTenIzJTCPaz7edjTnF95PaZ7zOtW5uhhfsvsqQpuTdI86Gv
	sIKywbQ4BHMJW3iqxRLpf6w01s2YzSnWOKiLVdfObhtpoRX47QVxBE8VWdDRgBqv+xZ+Mas/KTY
	aTvRNpoWCYbWf08H9z0mV+QlnK95ydJVa3vV7aGPBsO7/WYreUJ9sOA/KHy9BJIGMg924GDQ0Dl
	BA65q/AIAcQxqaswL+4/Izium9pwayJw2G+tp0jUPCNEsWCyCue338xA=
X-Received: by 2002:a05:6102:2d0e:b0:7d2:c903:515d with SMTP id ada2fe7eead31-7db48eaebd3mr4498484137.7.1796921416857;
        Thu, 10 Dec 2026 08:50:16 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.16
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:16 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 03/39] doc/functional-obex: Document Object Push test cases
Date: Thu, 10 Dec 2026 11:49:27 -0500
Message-ID: <20261210165003.3579200-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

Describe sending and receiving a file with OPP, so both the client and
the server side are covered on each host.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-obex.rst | 68 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/doc/functional-obex.rst b/doc/functional-obex.rst
index 6cca30978b42..349c84cdcc72 100644
--- a/doc/functional-obex.rst
+++ b/doc/functional-obex.rst
@@ -88,3 +88,71 @@ test_obexctl_list
 :Expected:
 	1. ``Connection successful``.
 	2. ``ls`` prints ``Type: file``, ``Name: test`` and ``Size: 4``.
+
+OBJECT PUSH
+===========
+
+Two hosts paired over BR/EDR, both running `obexd`, one sending a file
+to the other with the Object Push Profile (OPP):
+
+.. code-block::
+
+	+------------------------+                 +------------------------+
+	| host0                  |     BR/EDR      | host1                  |
+	| OPP client             | --------------> | OPP server             |
+	| bluetoothd, obexd      |                 | bluetoothd,            |
+	| bluetoothctl -a auto   |                 | obexd --auto-accept    |
+	| obexctl                |    OBEX OPP     | bluetoothctl -a auto   |
+	|                        | ==============> | files in /run/obex     |
+	+------------------------+                 +------------------------+
+
+	--> connection is initiated by      ==> files are transferred towards
+
+The hosts are paired with `bluetoothctl`, as in test_gap_pair_remove,
+see **functional-gap(7)**, whose ``auto`` agent also authorizes the OPP
+service on the server. The server runs `obexd` with ``--auto-accept``,
+so the objects pushed to it are stored in ``/run/obex`` without an OBEX
+agent.
+
+The client is driven through **obexctl(1)**, which can be reproduced
+manually with:
+
+.. code-block::
+
+	host1$ obexd --auto-accept --root=/run/obex
+	host0$ obexctl
+	[obex]# connect <host1 bdaddr> 00001105-0000-1000-8000-00805f9b34fb
+	[obex]# send <file>
+
+test_obexctl_opp_send
+---------------------
+
+:Setup: As above.
+
+:Steps:
+	1. Write a file of 1 MiB of random data on host0.
+	2. host0: ``connect <host1 bdaddr>
+	   00001105-0000-1000-8000-00805f9b34fb``.
+	3. host0: ``send <file>``.
+
+:Expected:
+	1. ``Connection successful``.
+	2. ``Attempting to send <file>``, then
+	   ``Transfer <path> Status: complete``.
+	3. The file stored in ``/run/obex`` on host1 has the same length
+	   and SHA-256 digest as the one sent.
+
+test_obexctl_opp_receive
+------------------------
+
+:Setup: As above, with the roles swapped: host1 is the OPP client,
+	running obexctl, and host0 the server, running `obexd` with
+	``--auto-accept``.
+
+:Steps: As for test_obexctl_opp_send, from host1 to host0.
+
+:Expected: As for test_obexctl_opp_send, with the file stored on host0.
+
+:Notes: Covers the same transfer in the opposite direction, so that both
+	the client and the server side of OPP are exercised on the host
+	initiating the pairing and on the one accepting it.
-- 
2.56.1

