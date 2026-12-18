Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797595954;
	b=5A6yshOCnMMI/fse65iHbfI8ig6UwfBMxvYSf5JTiMIvG5btm4OoviaKKWEcGgWEIvZs
	 qeM/Of3MNbNNr3VU2q1jFyfcVGwgQ9mNmoDDn1QQD4InofMNckGRdZatxjCjNEpSgB3er
	 5wzfmQnZdRdGLHu4i+y2qRo/QDdpW4vo3tHrnxFFR6hawdA++UNRmg7oKOhSD1GcHUrKc
	 77VtyZlrsqsNSsIwyz8VEakvREJbtbOrsMMt4xw7MRFbX6qH4q2Sgl0Tntts0ODR48X9G
	 uAkLhZ3hJ45cNkCOEkGuYuGV9zQ1DiHBoAPvntVj8lJ06WM4sNSwDg57cReMbvV1Zdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595954;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From:To:Cc:Message-ID:X-SimpleLogin-Type:
	 X-SimpleLogin-EmailLog-ID:X-SimpleLogin-Want-Signing;
	bh=q6qBA6SoWE5RV5H3aNSrgjRLG6S/QFInUUJTzJLcVe8=;
	b=tiPfzwRA53ie1/Rv2NlBhnG1jGX+F+F4wP3uvQzR80KqImTAPJiDa4jGzOH7/mBy6x/t
	 A/znEdQAG/B6tF2J4aaKpTrLD5oPdZUToUpGBolfw54+eBMqUD1OeYyfu/w6dj9t1WI0P
	 t1TDqBewlQCd/lteHBJQtksIXgLqNpQkOarTzv/hwum8CH5ay5TONpqKq3mt3BFJ70227
	 chXL+SgTHqlf4ldw7qtFd7jVakS+OfiBL/v60DwacJk5ATPdi7jEr7mwnmVZquPGaNmZZ
	 1toeUxML6IA8lrWXtNNoWeytVTHypswGWzKmTpbOq9KAMbSEWNTn0Ag1JK3RaHVBySA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=passmail.com;
	spf=pass smtp.mailfrom=passmail.com;
	dkim=pass header.d=passmail.com header.i=@passmail.com header.a=rsa-sha256 header.s=dkim header.b=tPHNM5WB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.170
Received: from mail-200170.simplelogin.co (mail-200170.simplelogin.co [176.119.200.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD37606A680
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 12:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD37606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=passmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=passmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=passmail.com header.i=@passmail.com header.a=rsa-sha256 header.s=dkim header.b=tPHNM5WB
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797595947;
	cv=none; b=LGq5J8DHL+QShXA3/hI+3i9vQgS+Z94WXIogKctstSNcQcKTdQN0AuDAO/0qyvb9W01FY+O5kp0DXQpWN1IPrUSrVszsT1oFZdLbqqWWOM0Hts/eW7UtJGWbcvpAl6ouu3BdB4b7E5CHzAqHSbeEhqZiKN05UXemTD82GwyUMZ3aQA3XlzkGVLJjVrSa43+zw7p7K+KyhFW3XJam9rqKc9WMmztBiHHGAZziT7kILnCsNolSSapYPD75BkHFO7LyaseukLD4vp/EZNtxVQLnbdHufGrN9LOn7sPu0SCSmtsKDZ4j0joMz3LFFDeXfS4DCPs5LK+YJ0FqPd6rmBGEbg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797595947; c=relaxed/simple;
	bh=fz4Yshbm+wxNw7f+NAc6syy4DENxen9umXIdMohHGfY=;
	h=Date:Subject:From:To:Cc; b=vTcWMItSN7CC9p4y/SiwkEg9CQutFbidw7OQJwXKZOV418/hCuqCoQMnDJEROLzqiqKNmoOLx+TD7zwj330v3XSXbvcjMFFHCSefYKOzNL2Wtigp7wVL0BgXa2SKqF+LKBWRQqWQFrBZi5Nk5JOjNqsKGjU8JpzCMPpVU3TgamALQ9cRIUstDWu6ygtoGgTbZqdJ5TjQ6HCTonGgsr8420w2Aq1nT4d+RhJQ7XR6/3dsDk/mtwZL8u/ByD4ZYiUYKYcatijgGnMAPpPRlqUgyKyYnGT4zx6C6DxoVFRroMhLCyLBatjzngPo4QOCorPNjHAuiMtRDIPSTvNoluDyWw==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=passmail.com;
	s=dkim; t=1797595947;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=q6qBA6SoWE5RV5H3aNSrgjRLG6S/QFInUUJTzJLcVe8=;
	b=tPHNM5WBzgDRZ9y8XNIhbKX8eljRHLxOjDEszVf8fh9d6EORDRqTUl0njhJTs9stySjx81
	8aRhHXVJVZ6+eh951MinsM8h0B8NgCfZDFBDnxLCsLf9TywX0iSRvdhJ6P4kNF4pujWYEC
	HJMZqsp8/16LAXjJBlvsUnzkhX8YTlQ=
Date: Fri, 18 Dec 2026 12:12:19 +0000
Subject: MT7927 (MT6639) Bluetooth firmware missing from linux-firmware
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: lk.gzpc0@passmail.com
To: chris.lu@mediatek.com,sean.wang@mediatek.com
Cc: linux-firmware@kernel.org,linux-bluetooth@vger.kernel.org
Message-ID: <179759594709.7.14640405981988203539.1872524480@passmail.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1872524480
X-SimpleLogin-Want-Signing: yes

Hi Chris, Sean,

Thank you for your work on MT7927 support in Linux! Wi-Fi works out of
the box on my card, but Bluetooth doesn't, because linux-firmware is
missing the file that btmtk requests:

  mediatek/mt7927/BT_RAM_CODE_MT6639_2_1_hdr.bin

The MT7927 Wi-Fi firmware was added in May, but not the Bluetooth file.
A community submission was closed, and as I understand it the file needs
to come from MediaTek:

  https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/946

My setup:
  Card:   MT7927, PCI 14c3:7927, Bluetooth USB 0e8d:6639
  Kernel: 7.3.9
  Distro: NixOS 26.05, linux-firmware 20261124

Without the file, Bluetooth is unusable and the USB device resets about
2.6 times per second:

  bluetooth hci0: Direct firmware load for
    mediatek/mt7927/BT_RAM_CODE_MT6639_2_1_hdr.bin failed with error -2
  Bluetooth: hci0: Failed to set up firmware (-2)

With the file extracted from ASUS's Windows driver (build
20260611041233), the controller starts normally, the resets stop, and a
Bluetooth speaker connects and plays audio.

Could MediaTek please submit this file to linux-firmware? I'm happy to test=
 any build if that helps too.

Thanks,
Samuel.

