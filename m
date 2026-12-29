Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517178;
	b=fVzy+RFhxWm+wLiNepDgYHzushxJx5tvXxGQcj+aC5bMqRQ5Qmmbl2hQXJhdkzEHyFSe
	 cGEqCiOgbusMFsvappmqonbWToMQENnZTNCw0jaLbIGu8KFYpxslRZA2Yw8LLCw7v1h5e
	 1/+mtynO3JpeLRAYzF4BA29mXu/2qrgjwBi5VL2S6/qi48lMZuvSvzEaToBKWQ+fz+sv9
	 F0WgTlX3HPCo2qV/oUBnSxuX15AizbNpJycuHW3+OA9ppRSb643ZxwUHsL42x4Zob50hv
	 nL4wT3tE2w3kcQ6orbzB/9CZIc6aEbWO9R8rC4W+dZj5dPYNm+18GPG1ZVS4y+hA+ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517178;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=sPf+AvTDNNkizrrWE54r2GkiOi4bAHaMdOYkSlk0wwA=;
	b=vsZTLQUoekn/gtL8gC50Gs7yXYp+Z/4rK6R51jKd2ERAqXteg2rKK5SCje35dUN6xY1O
	 etmuAt3Q46n+l/YyocfaPWoHfzQaZUcQ8pz/w9Os99DI7NZ++dTV51vFMfJW+ZL6ysoJD
	 P4oJqZF3dQMtJKeRyXmt0kUhmVnVVJaNwMWsTXFfp+49EbKpmf6LmZbGUHnqJC0X8M3jR
	 uXaGsx8895CX6qc70zyHA6J07WShhG2JRHqu+yKdP3uzxp0/QNyM+BZsj6taRLN1VyRfk
	 d17nY5dKJZ5Ip/UK72muFojooVSzmha14rW+8VDvodGtuzBW5BIpiPrapWapur6aKOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aNR6FIu2;
	arc=none smtp.remote-ip=209.85.222.227
Received: from mail-qk1-f227.google.com (mail-qk1-f227.google.com [209.85.222.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCBE606A682
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 04:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CCBE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aNR6FIu2
Received: by mail-qk1-f227.google.com with SMTP id af79cd13be357-94c649bfee7so443366485a.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 20:06:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517177; x=1799121977;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPf+AvTDNNkizrrWE54r2GkiOi4bAHaMdOYkSlk0wwA=;
        b=QNuVnyTr8EqCNEnvxSXVuZ5PzYlg9S9FTGp41v4B9Jo06sHzm2w7k3mPRhIrR+tJYD
         OTRQZz6GatAiBxO3qBqFBIvS1JNcUFJlzdtWUsANqp2BtSsGr9AoGxN3SqDpeMcGbUaK
         OIfwYi2GkiXM1XBasPrNfaWdvpe2Z0U1QBCFuAFlsM4f37Sr4McB38DcXfYK33+oUlrc
         exuri5uk2bDSsOrKW8DZL4oeNNuGAJg2zPWoFyPrK5dTdZgsDGQ+0+bUeuq6d4EWqRtg
         cbmk3UTzBtVZaDECSPxkGbxeqQorg+VQFcxbuOZty00AYMBliU5M8logQ0XIffIOnzX7
         N5Yg==
X-Forwarded-Encrypted: i=1; AL+hErHDUEaRzLwTy+wTRIEgZsZEZwvJj78+wPelrNQ3Z7NNW7hSyxDY1jZS+WpLe40jrLp+GG0UFEAGM+xpkhA+4nI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5nI6X7++Zh6Jg5HyFvKu/zGTiXTU3vyPoM1lQ3vmq/BvDlAgS
	l7DsUWeSCLnwEw+jysLqqJZSwiLGkQR6p08+Y0s7zC2mXocAsm2hXm1VtlHZ6Gj/uJtaC5NbIQN
	iHeXrCZSpWb+cT4BwLAP3biVUhcUWE0TCG7do1FQg59N41YdTKw5AfpGm2RshwFpwa6lGSBeAqg
	iSCY2IGOQTr8PbZdMNQUavWPILcvg1kgHL4KggPycaQZfIGtHIddnrA2soIX3y80fmAzBVkU0l2
	km3lmOC1JdP98n9c0fcxPrkvWVS
X-Gm-Gg: AZFdTZf24nYJ0zMseIov13Or5KZr0KFJDv1nT1mtwD17R6CrnQHVbenuI4/DIIih7Ru
	RkfjB9EjeT6x6k7l0cGVtGvWpU5XVVbfcrahIXabX1kcFDnbwjGc6NoZ9FoXHe0NoXiawuH+Ae1
	nXWjk/v7GBiJGgEDsWkPHIPvQNOXDAnpUOD/8lN+4tMnjWoc8mpCNxonPEi5l+AyB8qtYXxI053
	Z6G1oN1eJVea8Su8ik3hyrz1Dc92n63F5erh3+AjPumcmjqWoa2Z84yuqLxVNstCuaev4xczd6Z
	GjdqvvI7038F8D6dCreDF2EpsC5YqKnYpjxdSL+zvN8ir6SKtOjg8fGfOWoPZOudpUDVNfJ+/IV
	GxgDTwXObuzf5f3WYV/JxguJlWpWuG1Vt67/JGsDMvC+0QOhbhn+cWGVWpSaVDw0uttr4Jb6fRa
	xe3KIKfhksveIZF0rYY3h8vOZ0Lx0bUBT2hkjvAEbyudz9rWSlanKQlg==
X-Received: by 2002:a05:620a:489a:b0:94c:a02e:77dc with SMTP id af79cd13be357-9562d93afb0mr4206258985a.41.1798517177327;
        Mon, 28 Dec 2026 20:06:17 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-9538c051450sm59230785a.4.2026.12.28.20.06.16
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:06:17 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95370f75e01so808795485a.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 20:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517176; x=1799121976; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPf+AvTDNNkizrrWE54r2GkiOi4bAHaMdOYkSlk0wwA=;
        b=aNR6FIu2xZNfS0UjausqPV0dAQDFQMa1M5087TJ7P9nsyx2FsGaqXeq7x8b2zb3QJY
         ufnip+1uordRfwEe3FuW2jNozZEvHjRNxp/C9VWXKhoH/a6Vo0hTRvWcB+wRTLBRtW+7
         zWeZwaU0UZshEarGvMEFHd194qnr3mqSbYZm4=
X-Forwarded-Encrypted: i=1; AL+hErE5ifpIcpDYTN2pofx9g0lR+OYtcmIxW2YNmcYZ15jyDbojua7f/0CA5mzPOiaWC7Cfhd5f6lAo3ZpVue2Kvw4=@vger.kernel.org
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3962502185a.4.1798517176054;
        Mon, 28 Dec 2026 20:06:16 -0800 (PST)
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3962498285a.4.1798517175559;
        Mon, 28 Dec 2026 20:06:15 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm2066988485a.38.2026.12.28.20.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:06:14 -0800 (PST)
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
Subject: Re: [PATCH v2 1/2] arm64: dts: broadcom: bcm2712: rpi-5: Make Wifi MAC address unique
Date: Mon, 28 Dec 2026 20:06:11 -0800
Message-ID: <20261229040612.3480376-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
References: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com> <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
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

On Wed, 23 Dec 2026 15:49:06 -0800, Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org> wrote:
> From: Will Martindale <wmartindale@gmail.com>
> 
> Every Raspberry Pi 5 comes up with the same Wi-Fi MAC address,
> b8:27:eb:74:f2:6c, from the NVRAM file in linux-firmware.
> 
> The bootloader passes the board's own address in local-mac-address,
> but only fills in a property that is already there, in the node that
> the wifi0 alias points to. The property was in the first posting of
> this node [1] and was dropped in review.
> 
> Link: https://lore.kernel.org/all/20240731062814.215833-7-iivanov@suse.de/ [1]
> Fixes: 55ec7b1b9726 ("arm64: dts: broadcom: bcm2712: Add second SDHCI controller node")
> Tested-by: Luciano Nery <luciano@lucianonery.dev>
> Signed-off-by: Will Martindale <wmartindale@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/fixes, thanks!
--
Florian
