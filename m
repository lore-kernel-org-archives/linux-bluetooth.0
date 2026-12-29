Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517203;
	b=k9Yi7Ci1ScespfSdBALeLcM+Z2jPnnLPkRr7MAcvT4rVtijQ15MTsL6Ujqnngz1ttNvm
	 QUvHuGc0P9k9VUsY5sjQ9kzpIgWXMXjJikMIs8uiytFlno6cp4pQXALNWMYeCpv4B7AUd
	 TDcMaklBNpC5jaWqThtJKyQnAjPFHlg05AA+Ru0Pd/NTybf3FcwOZaoE3balmqiwLjrjE
	 kU8Xfe1aPI5bN43LSMDZTr4TiR6iHrxHA+90mX90+pG+gzzu8oD4WJMV7W89FL8lAI2eE
	 LPd6aesDKOc1nUJgBb2DqEujsEOODd4SzFnZswR8fV08amNhaa9ATEIDbEufVOP6rwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517203;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=7Q4GHWW5nSNno5AkBTRPjg625880fC9gKqjrxzgU1uU=;
	b=RBDhcDT2dzWddj79400XIEgZYoaay2Ad0jPA0B4MsFU61ML9dBjOYh7zWh0lRfX5VLl9
	 oC43fUreIXMa3HUzWDSllfAEqnPzsCt1NG2xIpXMqiibggeIZnC/a/iwDvpgDekVXKNnY
	 bi0uhsAqvOHMg3AkdZOurrheZiDgPomSHXMqyufqBtB3eyXSOYuGI73APxvcvyLFHV6ey
	 k9LqZM6yyusjBjdg5XoO0oYcEDDpTX+unloYclC4l+oxUab/Quj+TThFZFQLFNMEmBslF
	 8f00JDiUaBtU0NGPMaMGPlNjvRlsrvpaPkhmWVJj6fDhGs8wk802VDugD6niXjzVDlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QF+W6wxn;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E38F606A6A0
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 04:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E38F606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QF+W6wxn
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso16821255ad.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 20:06:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517202; x=1799122002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Q4GHWW5nSNno5AkBTRPjg625880fC9gKqjrxzgU1uU=;
        b=q3XveP3IPZrZP1IFKeoRW4sMznKhwpdNZJACrT6xjcC6A3oCUTIY5WgvNMmDCyZaDl
         QUrQ3OGJTmHo+wv4EBHvmN+6ixPAv0jIJexCa94xp5kd3UJZtN8Dbe+9Y+QTo2RokGkv
         nV9eAAdiV/lP0Xtte2nWqlR0UrAGlmv/18kKaKp0osmY/tgPaZl+fT5Y/YH3eLqEmpI0
         TWCZK6MManSPiRg25cCgROAMRw9QoX3OupR3zIXxOeRALR1BeelFDsJucVtQAWDUJqEu
         lWPW7eeC7cWqnrkrs2baXFZPREUhQQjRE0OVY35bikSUSxx+4je7c4wt1BegGM86zdhF
         XvEQ==
X-Forwarded-Encrypted: i=1; AL+hErGLUUf0HUbITLYVJ6vBU8QT3A2ZoNQkUngQdCB2F8MohRm4XmCCY4aNImcwGkfOdADl7dZXGz1Bj/ngRYkEmo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Nz75VA4ozSJYwMbuFwljV6+FGrf2mX8OVlqzp7vx2fGkRIKS
	XCnOMXtu7rs4ybyM/XqybzSXjY9dtsAo7dslYCOY5Ts+i77uoNjn/u1aZKiTacIDxUeA/kyrDc1
	EL2lwWhWCJy1ZT/xmaZZ3TvFT3y/ZNHC8dBNXIrKTNdx1VZSyZ/JAlvOjChMUOGf/X2pAuhvavx
	Cpim0g1d5G/khACApiuLqv/JOwcmA2zMIXY7LvoSgM0Ff2Kah3jzvYTgDTbSN0K55Kf1+snOWAO
	Op3iuW37pcthdti7o4Ltu/QKboc
X-Gm-Gg: AZFdTZcNKzYfxdDvLOP35Ib+CHdSxFJkpuVl6wuc9EWLwNHruNWSzs0fLA8vWWDx8jj
	hydcgTLyjW7Nl7ltCg5QexkC2OgArBsxwR40G9PFYganvRBd97ZSxu5yFS/wgbxLzD80ggywZej
	+kKZEsSXV+eymhipy1Qv/rfCjqZeZ5dp8e1iG0lXgabZF8ox6ciMQpuzyky+ZxAbJNr248GQUg2
	rErR8RAggt5079LWC+Rz6s1pWrRMy7q8qWnyPHxYjzwLKtDqUeGhli1WkpVzvyrLQySepHWwH/G
	Vo4oSbuWFJ+7t5JgJ9di7/n2JFtqbd0ICKGoqxDyeJR4RbcU31tGzTiBhUW0WcHJ6krPRgI26le
	zx0sj4MRRL1CcWtKCd5gs1XLKnw34H637QHNb5qRsdvuBtJn7r95/GbBVPERxNtmdA7eZLVrjfA
	LQVw3I5WuHJX3/tBjCD1McQPdZFTPMuRwQDm5iTckxnxIRGGc1
X-Received: by 2002:a17:902:d545:b0:2f0:3a37:c12b with SMTP id d9443c01a7336-2f7722fd370mr184016105ad.25.1798517201856;
        Mon, 28 Dec 2026 20:06:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f596f052b8sm10222425ad.5.2026.12.28.20.06.41
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:06:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9264e2269easo89515056d6.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 20:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517200; x=1799122000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Q4GHWW5nSNno5AkBTRPjg625880fC9gKqjrxzgU1uU=;
        b=QF+W6wxnmxhEzSUJZqORZVk8XMG4BN+9XSsYpYeHq5gmyc5Vfrc+amHGJWxerFQ8Ap
         /XWncv3+AyV1tbInkHnBn37go8wtSdxhi4Af4AZg1u8nohkmAz6v7poBv9bTBKFZGAJX
         YgARKHTrQzgtBRqRH6mfYuqh9t17YpzMz+Oz0=
X-Forwarded-Encrypted: i=1; AL+hErF5d8zhW48JdX+4z4Qmt6x9MavERwZruAH7SwoHcODJYk+HSplrs4pWTO/RDW/W9ChCSOKUnlZQF9PRkMbMApU=@vger.kernel.org
X-Received: by 2002:ad4:5f4c:0:b0:924:9f1e:1438 with SMTP id 6a1803df08f44-9249fc97e40mr386778636d6.21.1798517200517;
        Mon, 28 Dec 2026 20:06:40 -0800 (PST)
X-Received: by 2002:ad4:5f4c:0:b0:924:9f1e:1438 with SMTP id 6a1803df08f44-9249fc97e40mr386778146d6.21.1798517200081;
        Mon, 28 Dec 2026 20:06:40 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5bc8sm246879936d6.6.2026.12.28.20.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:06:39 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Stefan Wahren <wahrenst@gmx.net>,
	"Ivan T. Ivanov" <iivanov@suse.de>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stanimir Varbanov <svarbanov@suse.de>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	linux-kernel@vger.kernel.org,
	Luciano Nery <luciano@lucianonery.dev>,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	linux-bluetooth@vger.kernel.org,
	Will Martindale <wmartindale@gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: broadcom: bcm2712: rpi-5: Make Bluetooth address unique
Date: Mon, 28 Dec 2026 20:06:36 -0800
Message-ID: <20261229040636.3480591-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-2-59039f70c480@gmail.com>
References: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com> <20261223-rpi5-wifi-bt-address-v2-2-59039f70c480@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Wed, 23 Dec 2026 15:49:07 -0800, Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org> wrote:
> From: Will Martindale <wmartindale@gmail.com>
> 
> Since commit e0658261d1d2 ("Bluetooth: btbcm: Add default address for
> BCM4345C0") the kernel no longer uses the controller's default address,
> which is the same on every board, and without an address from the
> device tree BlueZ lists no controller on the Raspberry Pi 5.
> 
> The bootloader passes the board's own address in local-bd-address, but
> only fills in a property that is already there, in the node that the
> unnumbered bluetooth alias points to (it does not follow bluetooth0).
> The property was in the first posting of this node [1] and was dropped
> in review.
> 
> Link: https://lore.kernel.org/all/20240731062814.215833-8-iivanov@suse.de/ [1]
> Fixes: e0658261d1d2 ("Bluetooth: btbcm: Add default address for BCM4345C0")
> Tested-by: Luciano Nery <luciano@lucianonery.dev>
> Signed-off-by: Will Martindale <wmartindale@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/fixes, thanks!
--
Florian
