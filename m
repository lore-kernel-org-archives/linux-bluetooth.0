Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269608;
	b=EqIZOUEUPdzaw5br2nqmNaDFD77rHmnHwcmuesmDCUUqr+7f2rpvLdHzNdWuz0c5fgG3
	 LYAEGmV292TwOOJ1kpr5hA8caOMe6e3DWi12y1XfwVCYVifIIhCOrA0QKWd312JnXGQyF
	 zvmeEpAimcPRouMBQ81h34S3h2PoxKdJplSGgyObPxF6sQmkI4WCVvgxTKeKtH4S3Fa0y
	 nJDX+faEcqv1hq4AqjezqJhaxEEVLKtTRbAvLEQt8jQmDrRgD3q63G3qCiSuaeU9+8asx
	 p4Q6nigAU+f39ChJ/lqAesUYokX1/Ew+DsOYA59F4Kl9tW3SeAr2ikxq2e8bBA31LVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X81IJHxWlE32ix7kN8QLxVsGR3bxlYjg+e3P/qX5nfc=;
	b=iqt22T39p56M64KFPqjmK709NdgNmuYNTCM/Y/dLpSE5ImKlh7bjL/kec2AobtmypmyB
	 63tNXWQ6tE70gNT68jqEBiqYnz5KRYq+gVOJgRB+mY+GRnX5NK0bjU9PURTwyP3nL5ErB
	 qeWvdeklCco66+afkCr1/7bcUicvIb2FKVDStl4DoiK+uSqG1tcqgMM12LndwB8MFynRV
	 Dn1u7qg2lCeMh6DYHuipshMlOg+OHjGtphHltzvmTzGLe9eKNAgE4wL+1vlKxqr+F7nFT
	 zpPvJckP698RWwTBkd4//IJocHs3+xWSHIvOWtgQ3oMnJaL52GMQody3exOk09E4p/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFl1VXEO;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FBC606A686
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9FBC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFl1VXEO
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so1839880241.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269607; x=1797874407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X81IJHxWlE32ix7kN8QLxVsGR3bxlYjg+e3P/qX5nfc=;
        b=DFl1VXEOzGWOiNp+6ZPAOH2uT33n96lycWUJdNzk64hoeh/9LiZb/1y9WLymNs5g5n
         jxbzX7FmAzv80RrN1Qf3m+SDQ7eWzosmbSEuG49NSt6v8DrNmVosWQswZXnYHiOBA3iF
         ZIng88hJgv/E2RsnB2v1jOKv9wp5m0QBbKFTuaREu82FWSfIBNXo23Wc5KA+vuj1JAJ5
         EqosbXQo88qNrrFuflsSgIxLWFt8XVNIUTBUe08Ero+8dRdAZ+Yo3dq4pfnQdM8BD3Wr
         2mn92JjI0E1S5iQZJLsmeKmP3V7dyNak4YtE2eBZyuuTqrop/QQJGdHmVAnIiopsctkg
         bY2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269607; x=1797874407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=X81IJHxWlE32ix7kN8QLxVsGR3bxlYjg+e3P/qX5nfc=;
        b=xLcg0dYChq6OlMTxuaeQL5GIaEDHTXYFzE/v7MKQsuGepMpBF/23+RmRXcxXb7/JOX
         LTnJyYkr+UmLfmrTygI+4wgqEe/zX5w54ajSApyp3XUi0rDwe23IDiWTmNWohW8Xqrs0
         KMkpCqjdRJLAOOFmxmguDpwoknQfW4idp8B22uBRV6dmQhYOGl2yvR1Fy93YI423ct9V
         2LAx+bmLSBVnwN2170oyluN8dyi9uWSE6IRZ0VnH/9Ukeq8XVyK6SmwyUl6pIGxatYJw
         dDEJX8xq3fbNdxoRGwVUhp5E5RK4gdaQCnsHJHyCbZV7g5wpIihNzszOgm7RTsmaKQSU
         u6/w==
X-Gm-Message-State: AB4q+uEWElo0QBkMQQR344OpCpJ1jDJw9y1QyEbNp1ouzo3h+6JQILUw
	UUU/0AMkoxs1YWZOntsNzBXp/s2mFNNd9ZVw9jB59TfJoq014wigP4Y82dpiYVY/
X-Gm-Gg: AZFdTZc26NJrHBUMbdKipyY/OYuzyWu2CXomI/t7Jv1F8pe7JmhtYpcYnUZ6EcIvivN
	gJNrGce6+zB/G0O3TdHC24VwZ/1SeSqmin3B6q2rLp92P2QpaCEGNbBezlnOQoluUOpyMdf1AoD
	YvvzW6RsBLiM/A0kVjZLIJCpTgMvO7nJTYXfL4LgCAqxwMXh0wWMHEjDQmGOWzyk5tb5wi3Qy+f
	WtGND0ADdVi1nqK6ISv5tFegW5ItDlt68ZL+s/h137NoMXX160yg4TCj2uPodX5WYjnJwBTcj6X
	8I8ScShMrU2kqeMnZ4d9Vt9F8LgrRMm+9R43PftRAmFqwjlETOv9l2Col3F7rWwrbMoKLJtLhUT
	7xl7QfBtGiJ/a7QHiT3gd9LyTd8BFw2REH78BXQi4SNoWdXriPGY2Wc0fTcXDSNsIOpgxJNOJfY
	alQ3/k5arY7YeACBNkDhFqDgPRnhwylEjCtZupjmcp4zaWwISASXzLal3JEPv2dM40Au48ZrtCl
	1kYQdFMEs5mZzJQXWpX2piJOo8A3WA4RQUmyuW/27mOzTPKGra03VYYCnT1LVJhBG1dZHhWRonp
	9P2bzJAIoatOmU7vF8X4hio8Qgbh7zO9TjEpvKkuav+30hpXVbQ4lqZEJ1uB/HYsgPgd7fqc9zJ
	XLfAyexZlNfrd8PuQMdTe1Gz+uf9T6b2PWvex+zFqzoE2ZwJhsRkRguI=
X-Received: by 2002:a05:6102:3594:b0:7cf:61e8:c508 with SMTP id ada2fe7eead31-7db88d09ef8mr4637252137.21.1797269606677;
        Mon, 14 Dec 2026 09:33:26 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.26
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:26 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 26/39] doc/functional-bap: Document voice, mouse and power cycle test cases
Date: Mon, 14 Dec 2026 12:32:41 -0500
Message-ID: <20261214173255.1070867-27-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

Describe test_bap_unicast_hog running with a voice stream and a mouse
as well, and a unicast stream re-established after the initiator power
cycles its adapter.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 62 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 52 insertions(+), 10 deletions(-)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 00c6b928df97..db9113b3ae0c 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -238,32 +238,74 @@ while it also scans for and pairs with a HoG keyboard, as in
 host0 runs `bluetoothd` with ``ExportClaimedServices = read-write`` in
 the ``[GATT]`` section, as for the HID host of **functional-hog(7)**.
 
-test_bap_unicast_hog
---------------------
+test_bap_unicast_hog[keyboard|mouse-music|voice]
+-------------------------------------------------
 
-:Setup: As above.
+:Setup: As above, with either stream:
+
+	``music``
+		``client/scripts/bap-source-lc3.bt`` on the initiator and
+		``bap-sink-lc3.bt`` on the acceptor: stereo music on two CIS.
+
+	``voice``
+		``client/scripts/bap-duplex-lc3.bt`` on both: a voice call on
+		a single bidirectional CIS, see `DUPLEX UNICAST`_.
+
+	and either HID device on host2: ``client/scripts/hog-device.bt``,
+	a keyboard, or ``hog-mouse.bt``, a mouse, see **functional-hog(7)**.
 
 :Steps:
-	1. Pair the initiator with the acceptor, and acquire both
-	   transports, as in test_bap_unicast_transport_acquire.
-	2. host2: start `bluetoothctl` with ``client/scripts/hog-device.bt``.
+	1. Pair the initiator with the acceptor, and acquire all the
+	   transports of the initiator.
+	2. host2: start `bluetoothctl` with the HID device script.
 	3. Initiator: ``scan on``, then ``pair <host2 bdaddr>`` once found,
 	   while streaming.
 	4. Initiator: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
-	5. host2: notify the keyboard reports of test_hog[no-sci].
-	6. Initiator: ``transport.show <transport>`` for both transports.
+	5. host2: notify the reports of the keyboard, or of the mouse, see
+	   **functional-hog(7)**.
+	6. Initiator: ``transport.show <transport>`` for each transport.
 
 :Expected:
-	1. Both transports move to ``State: active``.
+	1. ``Acquire successful`` once per CIS, and all the transports move
+	   to ``State: active``.
 	2. ``Application registered`` on host2.
 	3. ``Pairing successful`` and ``ServicesResolved: yes``.
 	4. ``Notify started``.
 	5. Each report is notified to the initiator, in order.
-	6. Both transports are still ``State: active``.
+	6. All the transports are still ``State: active``.
 
 :Notes: Checks scanning, connecting a second device and HID traffic
 	run alongside an established CIS stream without disturbing it.
 
+test_bap_unicast_power_cycle
+----------------------------
+
+:Setup: As in `UNICAST`_, with the transports already created.
+
+:Steps:
+	1. Initiator: ``transport.acquire`` for both transports.
+	2. Initiator: ``power off``.
+	3. Initiator: ``power on``.
+	4. Initiator: ``transport.acquire`` for both transports again.
+
+:Expected:
+	1. Both transports move to ``State: active``.
+	2. ``Controller <initiator bdaddr> Powered: no``, the transports are
+	   removed, and ``Device <initiator bdaddr> Connected: no`` on the
+	   acceptor.
+	3. ``Powered: yes``, then the initiator connects to the acceptor on
+	   its own, as it is bonded and still advertising, and the
+	   transports are created again.
+	4. Both transports move to ``State: active``.
+
+:Notes: The acceptor, which is also connecting to the initiator it is
+	bonded with, does not act as client once reconnected, as the
+	connection is initiated by the initiator.
+
+	Turning the adapter off is done with ``power off``, i.e.
+	through the mgmt interface rather than **rfkill(8)**, as the
+	emulated controllers cannot be blocked.
+
 DUPLEX UNICAST
 ==============
 
-- 
2.56.1

