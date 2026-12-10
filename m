Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937145;
	b=my0ccuT2/y9hFA4lIZZTKQrv2qva+9r3TRDQ+c8XnxMxpfbCq5LVsNSCQxlAUOjF4PNm
	 mn6/ULKPdTVMXJFS2BVoVAsQYLuItlN5FgZ2T2ihf+sIBrKmG6GR2zBIQjGZTX+3tr9gu
	 5HvGOPo9KDxwjlvG5sl31Tgu2HdikZBN2odKhm0SWbqkdOwa+wwDXwLztpUJipNzd0ima
	 4HWyApOBf52hKa44PrNnAjDHmC3383yONJ82HphNS2uwZBbKaBf5/pti4QdWU4hOx5Fvl
	 5AuCZi/Aj9PTW9mfcf/NPdqVwmkXKB4UHhHylLhKiKu1XIxUoGuQC6NGYNcxhuC48kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=14AaJEXPGR8+JNlOkzCi2NSZYqvUix20NZFvy/DafBM=;
	b=yy9QMbC415UBy5LEuXWxG2NwwOXSq8pBuLiMLsxHzy8fMgGiASTfhZZFmIltihDFMEOx
	 QStW6hiKIP+jReTkEaIN2zRKEYJWeKhmEyYBBtTefyShza9iimWgmsoPvDUcGTF8wLi+2
	 4xWAb+lw65Ldb+CRn/puKLHv83LZGqA/2vvuwvvJi1Z08GG7K2km/vYQee3ijEk5tthNA
	 cdg6ynGumTViNqNy+gfme+7y6X0kxz4Y7Z13z5w8npIvLVo5Me3BnR0CvO85iuRczEhcf
	 DyEKe+edIwdusDXEhr0WSaADMfQuCqEzmE4d8rqO1nielfNctDHxuIyoza+hHB6DAOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muqKLqqO;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2C1606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD2C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muqKLqqO
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f02042fd22so105659e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937144; x=1797541944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=14AaJEXPGR8+JNlOkzCi2NSZYqvUix20NZFvy/DafBM=;
        b=muqKLqqOaduFmBCKvkTDKZlPImME4enmz1A2GMzYcPfM36EgfvGbZTE8CH+3eMiFbn
         NqtmhAkyIf5eT7eoULZP4ZUoAKYsvsJeZ46hllmqnBO8Dhhbdr7ES9RxLBqA+ZHHRy8W
         OqaPwiZAyOFsZOQLN+Hgz/eV3JjIIvBJjdcfrlI8/AYJTyLyAsBCDZSwyfz8F6snuqrI
         QVa+mpWIqdHjA9ZubjQuzKsUSXstHdSB6Isd5YNvR1SH1rO+nhWqGBawwTc1ad7JrsAB
         AbTXNpIim8YNbnuJQ7mzwjE8tEdtOA1Qm+E1ry1e0LQlo0GGFt1TmYDyjPhp7FqfL2OQ
         hq0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937144; x=1797541944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=14AaJEXPGR8+JNlOkzCi2NSZYqvUix20NZFvy/DafBM=;
        b=wAfP6ovEIKeaNC3cINcUSjE/KkdtcbpXVSkjQCv9iTEC6QeniUORUSwtr4a3bWmLz+
         BwRyHMX4I52DYibYDLmjdzG2nWEuRIal+DWTLBBbJMIny1n9pE56fhZg5bhXboYIr+R/
         S/+KnxcfwQtj/P3l5BVKNR6Ow+N0WHqfT2y+6XMCUIOFYw9WLY1mumMY64STxG5R7jI0
         2iMyCe6gSbCs6MpbXEyAu+oEkE9RvnbEk6LEuTiTCGMhMjmsIEOAs7BPSczrsYrNkF9H
         1rmxXHnr1/UalgP1qAAr2rB5arZz+lF0qMfLgaRwwTmzWFc4boEBbDE0dKfqE0lE9ted
         5Jtg==
X-Gm-Message-State: AB4q+uE7WL6iRerxmjmwYitdGRbB8QvUpr5GuK3WBbM+Ypk+etfb2LCn
	PZD7HHNOWC6khtQsh8msJxqorTH7BHPdJbFhPuCTihJWbvF7p3r0ggEQknfYOAZi
X-Gm-Gg: AZFdTZcUWLInLmd1Ay6/hgJfE8oDdKtBPQQZDWzR9y1P10nt+QmGOK1iu7yih5Plr/s
	47zICxi3d1oIFemMd/A7qNIshBdZAMSeXfWg1Ti7n+9rKRlRjIJgjkM8lwhlVVxsLJi0gJ4ChwD
	lL8hlB0G72PLLoHQNARov4RSLlQpn/OnNO1DXLS6tGffMx51rfV1in01BlotczKAfSlTYcRsNrK
	jZcyWK0ENTqAbRivCgYRjJqEXQtW/UtGaqdDu9FY/yk3whtZq9fmQj1qEMUaYLUB/wvoqlX+Flg
	6yfKrfVFoH637OxlRGsfK9KamrVu3ODhHFR/1pmnhPCaM6nM+Lb12aVZ1iexYjoLKg3yxTA+bic
	THUD55tUZLfsSgbOT2B75i4536hLx3QCvsX3d7JOxEhX3DkA1Q+r/GIrxc+xnA3qUckghdR6N4+
	z6uxSWUvBp3uPrLOrBDv9vdJ7K/UtCg4gpe2tfe2WQzs5c4ZE053FoorWI2905JFiP6i2utQHcK
	9ay1uwXoBuE+yoNhBVg0lC47HMOn94vvgRKmj/oMiSbqmiLxoC/Oo1qGW090rwA2icel7xghpuX
	kAeTKwAuvz8FTDoTn0neC25aUuDPjoNScGjT3ue9FgJlRnXJizWRdTxf/avzpNgRnelFcrewyfG
	aPxTkOJTvP5hcVEtbDODhLr+iTBtrAdr+9g8fkF09eRrXorHgfL+xsDvU
X-Received: by 2002:a05:6122:bc4:b0:5ee:13ad:6c8e with SMTP id 71dfb90a1353d-5f06764bd9amr716671e0c.17.1796937143751;
        Thu, 10 Dec 2026 13:12:23 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.23
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:23 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 31/39] doc/functional-a2dp: Document A2DP and HoG restart test case
Date: Thu, 10 Dec 2026 16:11:39 -0500
Message-ID: <20261210211148.3821870-32-luiz.dentz@gmail.com>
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

Describe an A2DP stream and a HoG device both reconnected once
bluetoothd of the source is restarted.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-a2dp.rst | 36 +++++++++++++++++++++++++++++++++---
 1 file changed, 33 insertions(+), 3 deletions(-)

diff --git a/doc/functional-a2dp.rst b/doc/functional-a2dp.rst
index ee56c9ce832a..20927648009a 100644
--- a/doc/functional-a2dp.rst
+++ b/doc/functional-a2dp.rst
@@ -231,9 +231,9 @@ test_a2dp_hog
 :Steps:
 	1. Pair, connect and acquire the transport, as in
 	   test_a2dp_transport_acquire.
-	2. Central: ``agent NoInputNoOutput`` and ``default-agent``, then
-	   ``scan on`` and ``pair <host2 bdaddr>`` once found, while
-	   streaming.
+	2. Central: ``agent off``, ``agent NoInputNoOutput`` and
+	   ``default-agent``, then ``scan on`` and ``pair <host2 bdaddr>``
+	   once found, while streaming.
 	3. Central: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
 	4. host2 notifies the keyboard reports of test_hog[no-sci].
 	5. Central: ``transport.show <transport>``.
@@ -247,3 +247,33 @@ test_a2dp_hog
 
 :Notes: Checks a HID device can be discovered, paired and used over LE
 	while an A2DP stream runs over BR/EDR.
+
+test_a2dp_hog_restart
+---------------------
+
+:Setup: As for test_a2dp_hog.
+
+:Steps:
+	1. As steps 1 to 4 of test_a2dp_hog.
+	2. Restart `bluetoothd` on the central, as ``systemctl restart
+	   bluetooth`` would: stop it and start it again with the same
+	   configuration and state directory.
+	3. Central: start `bluetoothctl` again with
+	   ``client/scripts/a2dp-source-sbc.bt``, then
+	   ``connect <host1 bdaddr>`` and acquire the transport.
+	4. Central: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``,
+	   then host2 notifies the keyboard reports.
+	5. Central: ``transport.show <transport>``.
+
+:Expected:
+	1. As for test_a2dp_hog.
+	2. ``Device <host1 bdaddr> Connected: no``, then the central
+	   connects to the HID device again on its own, as it is bonded and
+	   still advertising, and ``ServicesResolved: yes``.
+	3. ``Connection successful``, without pairing again, and the
+	   transport moves to ``State: active``.
+	4. ``Notify started``, and each report is notified to the central.
+	5. The transport is still ``State: active``.
+
+:Notes: The endpoints of `bluetoothctl` are gone with the daemon, which
+	is why it is started again to register them.
-- 
2.56.1

