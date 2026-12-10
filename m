Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921439;
	b=UZhQRjAMEfZAkkuNbK5nNZ6ZhkJDi46rud0C6CBFUCpqZMGUoiEaBxBgHwzEmHRajFQH
	 ed/SQrXEuwxYJFpcoCINTCsEI6XlgdO7/SvFXL9X4CakVhDouGa1K/ckX6ksZp0UZnZ6t
	 0nul43SrNyz8xPHEaEb06KhChlbwPpfOzXgdD+hKcSFw9lSleOZY8YmFH3FWFDKGXgwSq
	 niX8r/kDY0RpREmSar/Tl3rSnReXGPtrNWslS8dY6raFeB1bDNvdouss0QMpDoJ4J3a8I
	 oVfYVpUmYEBxMh7Czz8MaB7ocL1YNMiz3pP9MzP/BCpTG3xW1qp0IGCcBdweisZ6uWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q2zGQEoG0Msymrc6WM6h/4f4LHz8MQ2dYPjhmhNqVKg=;
	b=sqcXvheqx5gyyTKtoa10qIGC3xBOJF8jGffRqPoVmmOi7vz1rX50KfTHmdP8Tm6lPDQk
	 hqN8LygPV/5Wo0W9LjMlpcghG40afIQZgLb+DOSaAKdG842ko2iftJbFzqiau+uX1UQd1
	 yEKKDAQE1eFdM6cx2mPwcWZfdMTsT9J+5pqAlXnk5EeDNTcW0vkKzoyrh0jbrs0P+DY5i
	 G7OEy1S7Mt8nglpolphdhJostTx3eiq+wP2wBPjta8hUXo1vABrfwMB80ad1LjlA8brso
	 5rhZeHzzL3yCWhur4NTa1gQfcxS5w4xlOq+reJkneEuQ3EVTMCCwp9L/ftDtOI/8g8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DiDSJHTE;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA014606A33F
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA014606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DiDSJHTE
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d2bf046ceaso38632137.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921438; x=1797526238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q2zGQEoG0Msymrc6WM6h/4f4LHz8MQ2dYPjhmhNqVKg=;
        b=DiDSJHTEn+KmXtvi6uYttGSbJ0hy229qOeXmydImEtrvRgpbf5FGNlNTWoB9NerpZx
         j8sExW+Ylc6WobqjcPrkyTmmcSpWDTCc0GULSdkChEYbOzcp20Syfio23qt1dmtqmOwv
         dIsbnVAF8ihxmL/AZj1MCRUGBL2YdgfnsFrw16u31lSxXyzW2ikOyePm3DXlYTjW/fL6
         x2VDi11NrWY0O+4yPAKQy4yKQWBAo8ErATNHtMldX0qk4DbtOzCETso2IxSraFOC7afP
         0XExCX6tuW6gZShaxaQLuPRqKIRJ4B40zAF/V2QJhJo8EBApvAKaWFZcITSY08yA7aA0
         Q1UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921438; x=1797526238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q2zGQEoG0Msymrc6WM6h/4f4LHz8MQ2dYPjhmhNqVKg=;
        b=sETGIVBeJfZuoHWgu+HWI/xGwW+QrPQHEpf9Cqz3q9NM5BARJj73lg2SUgvaiYCthI
         b6pFSwpyq0/k76pq5Ww7CXKp7Y/55l7reIcI+rMWnLn2avmThgvQECkmD1R89N7C/B8y
         8z7DQnu1qzpMuA5NTconOBJqTVmCTNeS+SSpRlmvWRTYoaQpG1FHizFr/iYdindl9Euf
         bsZPd4Oqqo1ZKHDukeQHO9tRBJEghRX5Q3Vhjz4S1PF0qSCHxuWQcrbSQj3S6CLERVdv
         GjUsj+4lvnU5C5wryuVn2okNOd1FAjkjsWq/B7eYz/ubKGhPQ39DDNlwBnhInMQMU6ya
         Ie+g==
X-Gm-Message-State: AB4q+uHoEwwwI0gS6Ii94WVuCC7FO5zyB27CBuQ91lWWnkw14AyE077L
	rtV9EsSIO5amVvSbvwyjDFRIX7QOHd1Mm1EeZAPjj2sxucn6QySBtOslXhpUKdJu
X-Gm-Gg: AZFdTZeZwruKOzd1GIcFKJrC9arzjlUtFAs8Gd9NQDiRg4JBFokdtjGoXPQOM2BBA1k
	K8Bi54dG0VkpjRiMVWoLfKB7N0Xw6ZnWxwy+hOv0k7WjWNJOx8/LTD1Irul+9uO5UULztWio9nZ
	bG6hOvW4PYMotGm9ocF01CIyaw0Gq8BGVYB7+u7KB42LusJhD/6rsT2qEsEuwUlzy7f8ZP4tfDD
	FsPDO3+R7pEc0sO//d99fMZZcqdV7NyIMIqyOagVr3gY42/QLL9ZkZuuT2gEDALuztGyPSEBvwi
	tVaKWq6cD0YTi2hdvYRHpyVND9ddU+pBSnCeO1UETKx6moRBuz//wS2RSJznC8X4PTI7MvpMSP/
	mjMM1VnR2w7Etm3tGUw1qPtjeqgZ+lc2Lh5zWv9V2Ve2K8+ZC5ZH5ZFUaAnbTXL4xpV7F9QCzNb
	XjgeOoCYxsWoTS3P/Uwe6NZxlpyLzC/NL0BtLo0PyBMdJP7m73TY0hqio4WdBx2V4HPpU54PmwP
	WNNpT2c3ffq2seOveKZMvoUvIbYjmM21KXWW3mUoQXeKrVg8nkoxedHhxN9JYshUU8PFL0sd//C
	xonHVWox5AaLYRnBXaJ4luS9NcVOwnvydFks7wYyEpA1w02SvoWvMp0E/M+X9q+BR1449OqxUP4
	CDeS9Iz31ocCx1rpZz52xHq8MT0DRSaqzvFInnBQf+yHTaKGUv5L/c14=
X-Received: by 2002:a05:6102:3711:b0:7d0:6f1c:b3fc with SMTP id ada2fe7eead31-7db4887319fmr4525868137.0.1796921437614;
        Thu, 10 Dec 2026 08:50:37 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.36
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:37 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 26/39] doc/functional-bap: Document voice, mouse and power cycle test cases
Date: Thu, 10 Dec 2026 11:49:50 -0500
Message-ID: <20261210165003.3579200-27-luiz.dentz@gmail.com>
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

Describe test_bap_unicast_hog running with a voice stream and a mouse
as well, and a unicast stream re-established after the initiator power
cycles its adapter.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 62 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 52 insertions(+), 10 deletions(-)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index b355a12d38a0..9d522bc7bc56 100644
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

