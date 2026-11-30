Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.18.0.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052115;
	b=3nSsWyTSmwflN8RnerYKIFJAVwWfP3YhBH6rxECKjCIMHwlJhzUNvujFr3+Dd6SNxDkd
	 hnug0pD4qIAiFWM3BHRTsasDjsBjZjoP1D7RFZwdJc7SO/Yqeh/5k8wETINdTh50i02DR
	 YAJHCnHFQZ9eYTq5lPRdIJY/azcOPomqQ9VFN6OZhcZZIjaLXiDLifTn7gAw2/LolKVNz
	 hu3E5vSPxJWPeDtb6K65r4RR70zSqK7HxaWdwWoHvcG9TFXFoSFp1MchGMkepHl+kcadM
	 DshQVrJ9RPkeQbaFTQqT8vyWPLdpezk+r4k/TZFXWuAwR4JaQdO0Y0L0YgQyrV8iJQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Auth-Info:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+3DRDc2AKtFJyx7N+xysrbmyQzvYxuAbTJiSJ/n3qOY=;
	b=CRyh/jm2kruv8YP/XOdoq2NdTr3jEUIJgXZHXveYpHcijVbqIHca3lpNUk5V6nO9Dqi0
	 0x4ITtAGeuKfdFkeag2hnob+aavMao/38EL7GA4o6zIzGsSSZ+sQZODhzqz0jVM+kkpQ6
	 0i3zl2QcoJb0OyWJ2JQkErbQQvh+lAtAkCmYtAtWBLBqBon1UoGyPupk8DOZu84scd6hq
	 2YvOhqq3zd1jDHgzEkrGjqV2iEWxMLHaLvR+f24yPc2Fty59vC7WhBlFVVukvucjnIum2
	 n4wLUpEzE3A6HyMioUSWehmfXJJJm2jxFoREzBBbaDiSkf6kI3nOBvi6YMfFfh47hew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=muenchen-mail.de;
	spf=pass smtp.mailfrom=muenchen-mail.de;
	dkim=pass header.d=muenchen-mail.de header.i=@muenchen-mail.de header.a=rsa-sha256 header.s=r1 header.b=EI1wyske;
	arc=none smtp.remote-ip=212.18.0.9
Received: from mail-out.m-online.net (mail-out.m-online.net [212.18.0.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379B0606A327;
	Mon, 30 Nov 2026 15:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 379B0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=muenchen-mail.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=muenchen-mail.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=muenchen-mail.de header.i=@muenchen-mail.de header.a=rsa-sha256 header.s=r1 header.b=EI1wyske
Received: from mail-out.m-online.net (mail-out.m-online.net [212.18.0.9])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jdSRX1khRz1r86q;
	Mon, 30 Nov 2026 16:21:44 +0100 (CET)
DKIM-Signature: a=rsa-sha256; bh=+3DRDc2AKtFJyx7N+xysrbmyQzvYxuAbTJiSJ/n3qOY=;
        c=relaxed/relaxed; d=muenchen-mail.de;
        h=Date:From:To:Message-ID:Subject;
        s=r1; t=1796052104; v=1;
        b=EI1wyske88LuroKLPl2aSPmkM0VQqpPYEwOHGFvQbja5qN5hrt7Hr4FAbFbXR/Ie
         lXWyC9AIr8zpHcKd6K08XdnXkxesLew2PZcoVaA6zoYAg0JvexicbyflB4Ll4zZS
         Ida8X/2BrVJFhiEdFiUum8tPF5Q9OltnSiFKVwBeKI9W+RSeVlOhr8Z1zsCU8xD+
         bHM8ygf4kF6F3GGn+vpuKwnOXkSUkqTLnsW1xMUP10LjY1BTms69Yy14Et310Ofr
         c9eUTZ0U1n6XLi1nwv2AuwAFlUoy6AgPRm4xpmp2WRF3veEQAcse7eH91xtHF0iU
         CsqvIXYOzc1Vypps+c0Bxw==
Received: from frontend03.mail.m-online.net (unknown [192.168.6.182])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jdSRW73hFz1r86j;
	Mon, 30 Nov 2026 16:21:43 +0100 (CET)
X-Auth-Info: DNZX0QPSwXBjw/H2ey05XTLs6OpEseMFy23O24ihkRiOR+wX+91by3wLj5TPDRJ8
Received: from wiesel.intern (ppp-212-114-182-19.dynamic.mnet-online.de [212.114.182.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits))
	(No client certificate requested)
	by mail.mnet-online.de (Postfix) with ESMTPSA id 4jdSRT31Xgz1qqlW;
	Mon, 30 Nov 2026 16:21:41 +0100 (CET)
Received: from murmel.intern (unknown [IPv6:fdea:9b79:8984:1:bc7f:36b8:d897:ad34])
	by wiesel.intern (Postfix) with ESMTP id 19F8479A0456;
	Mon, 30 Nov 2026 16:21:40 +0100 (CET)
From: Thomas Gerner <thomas.gerner@muenchen-mail.de>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Thomas Gerner <thomas.gerner@muenchen-mail.de>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH v3 0/2] Enable bluetooth on BeagleV-Ahead
Date: Mon, 30 Nov 2026 16:20:49 +0100
Message-ID: <20261130152100.164892-1-thomas.gerner@muenchen-mail.de>
X-Mailer: git-send-email 2.53.0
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

The single board system BeagleV-Ahead uses a Ampak AP6203BM chip for wifi
and bluetooth. Wifi is already enabled for this board. The bluetooth
module of the chip connects by UART and PCM to the TH1520 SOC. The PCM
interface is currently not used because of missing I2S drivers for the
SOC and may be added with a later patch.

This patch set enables bluetooth.

The patch to the bluetooth driver btbcm.c prevents the error message

Bluetooth: hci0: unexpected cc 0x204b length: 1 < 3
Bluetooth: hci0: Opcode 0x204b failed: -38

printed by the hci driver which prevents bluetooth from successful
initializing.

The patch to th1520-beaglev-ahead.dts adds the bluetooth module to the
BeagleV-Ahead device tree.

Thomas Gerner (2):
  Bluetooth: btbcm: disable read tx power for BeagleV-Ahead
  riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead

 .../boot/dts/thead/th1520-beaglev-ahead.dts   | 84 +++++++++++++++++++
 drivers/bluetooth/btbcm.c                     |  9 ++
 2 files changed, 93 insertions(+)

-- 
2.53.0

