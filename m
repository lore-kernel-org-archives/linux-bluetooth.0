Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798233524;
	b=bLG+huMskL6d5M0u3o10isw3nBJjBgIQM3UFmvXSnuxCj/ReiS7G6yRMnuLwHP6H35vA
	 Cb3777AQMLNH0l7ycSOcAIivugcSuC5MGB7a1yP0i45ZfBGPVDrGqDVTkqwd+rh3DwkFG
	 pzULxL2jjzXQiKVqleSP9sqIwSqCLdHqE8MtBBsIGZy1G9fjdSUe+66ZB9Xh9P2gjd8l4
	 q3ev4fkELiKbvbnuL+2TooYPvCc5V3a9rXhex6OFRMJt71W1cZISWhVvCDHYjkZaM/MmU
	 hYDuQwXgMsCtCOUBefAG/Q64Av2pmWpqIqGBNejd34JtY8ZIUzvJa2H8nwZ4V1Scu1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=omr1i1FPdjZix2g8al6nrePMUBr29v9+c5mZQk5zg4Q=;
	b=uWBfT6vQW/9YrXVQ55PWzSk71fZcJjxkOoQrO3ydR+mqcoILgV0sYbmJplEscHdKcl32
	 3gNJz438OZRpk7MPMsRzRRywfvHINugMx5y6eYpUoK8V2oleR0lvINarBoxqraARIXOje
	 Nfd1UlW7haE7oZU0hU8MGrbUaXAfq1Wm9YyD8NkZ1jY+mdmnK6h/7CQu1W4QhWowGC4QX
	 6Vm06auww6pdRHV2AOcyRXIKDOozc0GMvnKoOrSUmzqasdDjHCkdBKOts/p7voeu1f76z
	 Z7WdV8CCs+YVomFhDzGQsaq/MnciWm65Yju3Ka9NjwDSgR1I/13dmZDwMo3KQFOavbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tR/a3ajg";
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78712606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 21:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78712606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tR/a3ajg
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so2895089a12.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 13:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233524; x=1798838324; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=omr1i1FPdjZix2g8al6nrePMUBr29v9+c5mZQk5zg4Q=;
        b=tR/a3ajgSoWMrvx/gvYmTEavzPd0AT/YkMjAFefDLQWGzpK7B3Rfz/9MMZ3OOv6VIL
         gpsLji+dTEZ7D+Ha9xkAJmwrCv6tCh0I73+ED7+BsCYo7uTdbWBa6e9u+ggx1Zycg9DP
         Y8Au238tM8Mf7OsUFrM5DnyBRjbOgmmxWx6dAU+DnP002Zjy4ulkFcrKOYq1OTNUhnhd
         kUlJUQRpzA8F4fR5IXOwzbYicTnGSbue0psgRrsEJai4ld+rdslzPzguUyiim5KMz/5c
         lzpIxPsSfGEKlzKWy4fvccAR7kchrUYehoYRXr0PBzeLR/KqNi7RDW/VOZvu57A7tg2k
         tjig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233524; x=1798838324;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=omr1i1FPdjZix2g8al6nrePMUBr29v9+c5mZQk5zg4Q=;
        b=0CGIEl35M9jBgRgK3BfUjHrsPxdXQ4KervQEuU1QwhNoAeCk3CQxnWWpAm9CC+wuKO
         +HIZcF7/8sDTwwULSxFVIyNKEkTRfuMkRimkNlQAYqk7Pu/R7ydlJQOBTXL0LCU5dVyk
         ULugaZdN5hxK0ifuz11O7ruNGHKmpmZygbWAgdeO9Vh/un7JHu5QamYWINaFJJ+trXfw
         h4Wp+X1oiQHGhV63z7dVrYMaVv6rAH/DxA7Hh8quFISbLvjHtBDLk6dUSZ6+ofVp11uR
         qIcoF4aidSSqn0nWFzbLTxHKYrcfDJ9Cju77OEfLsRkTmt/JQjNSfMKlhiC/C4lKNk7u
         A1Qw==
X-Gm-Message-State: AB4q+uFtsaxdtiCm0sIPZiaKb4nWdcLGcfVwRc5GtV0lL9nOvxgzSy5j
	wbNTNn57dwCBrfXi70I3NL+R/Mx6uXffmNEkLOvz1hqK/TVZgtUznIVEcwD0fQ==
X-Gm-Gg: AZFdTZc2CxzFZbAPhYqt9YzGqwCqyK7rH4liY7T0TA7ATgxoLLxxvhFqabiHT6voQ1H
	NZ0oBuwshooabombSYjssVQNWbivz4+cJ4Bc5Cgr4KcpYa9qRrU40dUBxhwvvhgc2L3W/hisLxi
	RXVkT2xYwHtkgP1aqwZvnzNAhES1JTqR0RJHtVCESAlubU4hnUqL9BmN1t7EIaT4bRL6Rq0z6IE
	URQbivbZXU5F1aFfIpHAO8vrDWw2BHjHK1D7ROivCTvwRYeTTKl2RAsd1KlVg/YAGYaJAbyJ/vw
	w7OgHwY7omrPPCNVbW0HZcl91okhq1TaTqcR0/7Um/SdjQ3T+LCB6ARBeRcZz8UdR/FQ0dCVZlF
	1yN+jjLMrrUpAkRamudy0+IOviU3C+5ABxDoCzeadgESKfw/SBj50x3qKIVptGHKrgk9DQ+2Mbt
	IZTZh92lYW0nsQ0jZBD1qYluwTNPfCPx+d130JvwWa+SQMzVvm3Y2XnST/yV2AspEaIfftJ4Bwy
	qAPiLYxIJv+XoFlSOvKVT0E/FoAFwm4OPVJDGL0+k9V36G9J/xGN8dh1wvh8VqmF+EzsL4PPkPj
	KmIxQWUezg==
X-Received: by 2002:a17:90b:4f44:b0:3b9:4b07:8b2c with SMTP id 98e67ed59e1d1-3bbbb48d982mr10018805a91.17.1798233523752;
        Fri, 25 Dec 2026 13:18:43 -0800 (PST)
Received: from [172.17.0.2] ([20.120.231.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm34582755a91.12.2026.12.25.13.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:18:43 -0800 (PST)
Message-ID: <6b2eddb3.b0cbb058.3cf4db.2294@mx.google.com>
Date: Fri, 25 Dec 2026 13:18:43 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7399617673108165832=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, _@tawheed.cc
Subject: RE: [BlueZ,v2,1/2] gatt-database: Restore app CCCs on reconnect
In-Reply-To: <b5af70bb-4bed-4d31-b047-f348d99642ca@tawheed.cc>
References: <b5af70bb-4bed-4d31-b047-f348d99642ca@tawheed.cc>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7399617673108165832==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1253901/

---Test result---

Test Summary:
CheckPatch                    PASS      0.34 seconds
GitLint                       PASS      0.19 seconds
BuildEll                      PASS      16.35 seconds
BluezMake                     PASS      233.83 seconds
CheckSmatch                   PASS      238.85 seconds
bluezmakeextell               PASS      76.34 seconds
TestFunctional                FAIL      1622.09 seconds
IncrementalBuild              PASS      235.31 seconds
ScanBuild                     WARNING   860.08 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts20-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed
##############################
Test: ScanBuild - WARNING
Desc: Run Scan Build
Output:
tools/btgatt-client.c:1822:2: warning: Value stored to 'argv' is never read [deadcode.DeadStores]
 1822 |         argv += optind;
      |         ^       ~~~~~~
1 warning generated.
tools/btgatt-server.c:1204:2: warning: Value stored to 'argv' is never read [deadcode.DeadStores]
 1204 |         argv -= optind;
      |         ^       ~~~~~~
1 warning generated.



https://github.com/bluez/bluez/pull/3101

---
Regards,
Linux Bluetooth


--===============7399617673108165832==--
