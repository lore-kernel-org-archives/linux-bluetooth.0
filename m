Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482433;
	b=DM96XwL3wQqbLDMCeYd6ZIYigeXYNDT4DCiYPM8oaWgIxpDFgItn/WuCqkIOMFhbUZb6
	 1pqYiaE7nH079H+lctNaS3fxbeDmDJAHQvRbP9zrd+9D2bGDVmSwYRiZNY1yDtKSFMjfW
	 t+xe8PN2ma2bNwQV7wQ3WGGbdqxjS24oSmMdqNvMCm3DlOhMT1b1UN5ksyMsPlt5wQIJT
	 m0UyCkYcQc9fJOn9b92jyOfy8XtmWZTwHkhe49koVzmpz62IC794SbPmODLHywXRSyO7s
	 CFc/eC6h81ZFa5NLUZU7TvzkynUy+SEDnXhU5mRtMQ0f7LZB15UBksjxdBt/cJHxBuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uYtJqRb/mdkB8kIqZqm7PM2xTsfaop9emYuVpEDYSIQ=;
	b=eqGWZ3iABApaiL9Bn0KThfiutoH9MKReTciVnt8GTKcvO1a8Q3SuWzC1GbW350DHCcWJ
	 qis5rzivKsX17tubcacfp80J3DiC5n6rYsZj+SvToWGAPbmnZvaXTbHGmaPk9nJe39CVM
	 C0cQlByvv7fVM+A73dfTyQaXZ4I3/3ku2P+bTazQvc6TFJPRxwhBXgZu3fYFdXjYKPmhs
	 gV82rDbXQgjqzMFCXcl+kM9xznjTUAQ4EpcLBCQw4tDZ/RUM1AV7RH8U94qziPXAnko9m
	 4OZvjVNZpKelrVH6JXW+HjaO8KONp6XlL67klv5WaRA6A/+byrdy8B8Ss2ANQw+QYPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqmmUq9P;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A63606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 18:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqmmUq9P
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so43698055e9.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 10:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798482431; x=1799087231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uYtJqRb/mdkB8kIqZqm7PM2xTsfaop9emYuVpEDYSIQ=;
        b=oqmmUq9PDRMrEjrf4crCh2xf+zOLBT31Ikg7tqRjGWeynIRdmbugOB7zX0bGgbGXAr
         ouQozrxczc0ynyxqw1l00JhC/gcXeNsGSsgkPSsTdJFr2oQa849WDOm56TkL/im34S01
         lJ4Zs1cSI/U1GvBGZLiExNMFbWkaDTmQ0UTPrxGB1xUwWdVfuws9/aWkBGcauxn9afN+
         +zFjDC4SVETKX+Qo0eL/a7JIZXr1XP7HxssusiQn/EZrtq0006jfEieNYjdkbaqL1h92
         OI+mB/fhWuUJ0rPEaLi4aXrFheoD2VHY4hoz9YqYc+91H/RT5etRPu2Mn9R0348VIu0/
         Kb9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482431; x=1799087231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uYtJqRb/mdkB8kIqZqm7PM2xTsfaop9emYuVpEDYSIQ=;
        b=PICuXFAx+cn89B08r/MLtsP0luGGKMo4seB8lmUHVBl058xhoghu5SXl0oKFQ/tV0q
         Iy/SC60Q/l9qPdEb5sxyFB3tCIAaV7+WVhtxTmoFZh+M5GAPk7JRRsYitADPBEdAMEK0
         RKUoUZoMLTOYQIM8bxr0z9zKnYJiPAtERSM8tL9QG3+F81hQUWtiVQQeT20r/n05r1y1
         AJ1nYEZ71scH4eWVRIwDPA8pG8TZoaOB+COQSMvhdB4doJxoHvJfxlwIE0W5dOetPEev
         p36pftVaNooSle2cUwisFLJgqVYz6wrrEQs2rHMsEyW4C0ltr6nA0KF0UgLbpr5DG6lD
         881A==
X-Gm-Message-State: AB4q+uEOSjV66QQ38HhAlJb+jfLXXJvW9yjWNTtgiyDQuNUJGI6HESIO
	crcwWjlizQ+U80rbL2Uy49ZvwInK+PltsKZnxLaua+g1cFX9rbDWalxdJnoEQwy94vU=
X-Gm-Gg: AZFdTZduJq2rrRGR68SlH4wodxqtp5wo6KWK4sGdCaKRLoilC0RN+YTVFoJzhQIt8Oa
	HYkkxk+JwjdbL2nO/rFw9dx5ckhpddasNmSoydWvw2MyomIwLFW3hBpxk5rfGKH3h7VmyzbkFOs
	1ZYv6T9+AWEzNUf8hrr8Tw3NRbMlEbZUreT+J/NGYMKcHuvRNod0K4WGxgQfz4Fxcp7Yu50xTZQ
	UsTdSctNBPZx+cXH7gT72IRLRg+DVj+nzJp+CADb5O9HmsuULmUA8c7P1vNYygs7AfjtiFdRCB2
	JECVBnE+3fxVH9fofi/RfcnJwQOJCK6q0m7OHClvdycxSXfQj5RJyMWZ+0RGWj2rFW+4fv4cic9
	fDWVmj81c7MBuNJRBDnQS1ykIaUFQda8tDIiNrb2O9THhoVl31njK9D3LlR44kqZvCH8Qg5HuxL
	l2g8hNGX1lVkKHQXr+PcGPZaN6a7KJu5p2vhnUvvbcQu55HnOQ/BTarPJcS9fyC/TOeiRLlyKyS
	ppa4jr10ptIMwDlpRMXOPvPeBIfGsVWHOVjJ13Abcd2MVY8oCnlmbkxhGA+rRsaL3JlbCj3CQ5q
	uE9DbXzOnhKELBB+geLhXxY5NMLUxyHifMr5He5mgb7nO+xA4AxUkgpnC1iqpBbW+FrdC8kTRSz
	SiyPfcn2jrUe6ZCgnydoxLWljQ4WV1oI=
X-Received: by 2002:a05:600c:1381:b0:4bf:3b66:7039 with SMTP id 5b1f17b1804b1-4bf3b6671a1mr33896005e9.10.1798482430995;
        Mon, 28 Dec 2026 10:27:10 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm42748682f8f.8.2026.12.28.10.27.10
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:27:10 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: Re: RTL8761BU: fw 0xdfc6d922 drops BLE mouse (LL Response Timeout), 0x09a98a6b stable
Date: Mon, 28 Dec 2026 18:27:09 +0000
Message-ID: <20261228182709.1449982-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAMon-aSJKq--_0YtT3+ahOfcoLXzeqgZrdPL4VKq6Gk0a8qHoQ@mail.gmail.com>
References: <CAMon-aSJKq--_0YtT3+ahOfcoLXzeqgZrdPL4VKq6Gk0a8qHoQ@mail.gmail.com>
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

Hi,

I see the same with an Xbox Series X|S controller (045e:0b13, LE HID) on a
TP-Link UB5A, which has the same USB ID (2357:0604, RTL8761BU).

With fw 0xdfc6d922 the controller drops at random with reason 0x22 (LL
Response Timeout). In a btmon capture its input reports arrived at most
31 ms apart until 13 ms before the disconnect. An A2DP stream to a headset
on the same adapter carried on without a break. I haven't tested without
the headset.

I then updated the controller's own firmware from 5.09 to 5.23 and it dropped
with 0x22 again, still on 0xdfc6d922.

Next I tried fw 0xddd5c761, which is not in linux-firmware. It comes from
TP-Link's Windows driver 1.9.1038.3023 (30 July 2026, Microsoft Update
Catalog), file rtl8761b_mp_chip_bt40_fw_asic_rom_patch_new.dat, sha256
f48cf7124028206bb049740cd4cb0c63c5ad6315febec19f5cf248138b663a47, used with
the rtl8761bu_config.bin from linux-firmware.

That stopped the drops, but after a while the adapter can't reach any device
until I turn Bluetooth off and on, which doesn't reload the firmware. It also
happens with USB autosuspend off. I never saw this with 0xdfc6d922, which ran
for five days without needing it. I haven't checked whether it happens on
Windows.

I've now used 0x09a98a6b (linux-firmware commit 45dc5f0b8e2f) for about
20 hours, including a night idle, and have seen neither problem so far. The
controller and headset have both been in use and reconnect every time.

Could Realtek provide an updated firmware for linux-firmware? Until then,
could linux-firmware go back to 0x09a98a6b for the RTL8761BU?

Kernel 7.0.0 (Ubuntu), BlueZ 5.85. The Xbox case was first reported in
https://bugzilla.kernel.org/show_bug.cgi?id=219234
and xpadneo lists 0xdfc6d922 as known bad for the RTL8761BU:
https://github.com/atar-axis/xpadneo/blob/master/docs/BT_DONGLES.md

Thanks,
Darren
