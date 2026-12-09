Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844648;
	b=SRQpWNlaCxZHGZvhRKjsHdgtpqYp98Lj2DKCLp17Nkt8ESqQgV9LHmRnS39lPsgo1nyJ
	 WCzrYnx1aqWXX25KIr1Np6UxrCwenpUnY1bbp5rFklv5iuAVgCMqRaDvNE/DdNxj2deuR
	 dCiGmhpkSmZ4rLRuQ9jg3oWwkS5MN7+yghp3SuZyXxxpq13mvDlvetwxkZ8ZQH5bUxMCX
	 UFpzxaVvowQf9CvPm5sxKTyvfrTebjvThDpNrNpDaa9GbLpd7TocGNoudVBo1MGYllB5z
	 TzybQR/VoBNKEWFq83viCW6vE3tBMeJg77rS1XEnkQIeY8NvGqZYDQbC5MAL9/OkRSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=/35r3HLw8zxlDIAU+i4WSGNP2SIeeUVlpGZaB6tYdFQ=;
	b=nd0mlic1XDK8txINCpjz8GeR+/olpLTM03IybiqK+RXY3hKjZoXMFrD9S8rw0nddUG2M
	 QfCEOyAcOfpSjJEr/5ohlj0s6vegfw+TzV2kf2VDO2hmIv7jZv9OvZ8buDvrgaJ9m5k+6
	 3PHRH+OY2LTAuZK2DmNzrqF+QmLyqN20r5xV9wC/p4oDcXwh5Tz2QtlZkMFixjWRAJu0p
	 y2jaGTIxZLva+S9CtBxYqbuKhCJZXx+U/mLGybpougfXyD51e3elEUBltK2QQWt1/43x6
	 L7izmOUxWyAURU9NojlYdafIYl41jguTPm738PWrmZei3KGR7lReKniWCd+yk84SZMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU6Z1Jef;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5CA606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 19:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D5CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU6Z1Jef
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9213f004a14so18513586d6.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 11:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844647; x=1797449447; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/35r3HLw8zxlDIAU+i4WSGNP2SIeeUVlpGZaB6tYdFQ=;
        b=UU6Z1Jef1WFHVVXMRb8f9MwZaBvM1wXoGdIebYgxK1xUv8zf56p79b23JGt3zCAcZK
         KLTL6my9Dn3EGYjZq9Fv2gMQ5D3YVR91NGbgUJKUFPxw4/V3x2e0YLARYfyboBMdeBQ2
         y22+8ssSd74xWIiGTzZAPQzGCyZBE1WhSJoGIFty33pJMt87q3Q/38c55hx8PWs3wjmP
         my3n5c+62iB/56B2XjJ4xkcp/eLRHN3sg1I3VXzQuoVOe6OIhHEGAhTGnzy/NlUoX2Uf
         ue36IEcKMcRqdY0Cct3y7TYJ4ZLptNJ5eodQdkkmKbrv7VRiNG9ssyR7Zof65OWr++J4
         o/4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844647; x=1797449447;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/35r3HLw8zxlDIAU+i4WSGNP2SIeeUVlpGZaB6tYdFQ=;
        b=iKL9PaoUgdVYetlrLmUesY7rj00aCgQUhzQGNPuxSck1DKJZiWrqSaYNeM/YSsPucg
         pvSRyeGRukqe3Hd40yGIJco/ed06EJhzdOvDfWOaGd1yTTBZJLYN1Sy33aCDHFJua2x7
         wsRxoPHKi0/Cu7uBWgOtrHyVBznKLUYBQsfxprdSmrE4RlpzbwoxtRzngyp23LfBW0LN
         YRVDEkEVUoEKlb2G1xqza6zAhopWRS5RP2fjmt8sfMGNZyPCfrFD2Xx/XvppEAz3Paew
         mVPxpgTq2uS0DCCgKoqcgU6co0v8zyma0KXDlfMbAlWQGS7xZXg2FSjhdeoOihUkLMdj
         2CHA==
X-Gm-Message-State: AB4q+uEscxom1BIi1i+9URdliqvGeQXg5ybv1oY/GxSNlokHFe8ZuyTB
	cS1eThnKOxakWCKytVNf5B9pY+Lpyd6dyuDLWPgwOBFHUqPt13VJJnPBTcRJZw==
X-Gm-Gg: AZFdTZeSIAWV4eYJGCqEneQuzpavBI1vvPTeikUMukzlLTw2DGAjjUCWOb9CziPw4WB
	lIT7GZiehh1+c32Vo7Bv9KrpDOheePbnAnBBFeoelNpfQ4LrwCjfjA0Yhi9HrrVbSi5/EoIvxsC
	AP0xFPtATXnPV0GvebwNk1k8FWXy6vEbsoUrRfQxiR3GdedYa2ruGblQjImS8ayRrnMvzwxXeGi
	S0B0iIz/x9ka75tvLcEW9+cW6jIDRWIbyeQicQvuSeCMfMe6G4n+TTZ+I8V/z/4eXEhD4ml8gAf
	iZVFzJ7oR6oLYnWBp9GBgvmr36tXeGDDUMWy4472fFCMxs5VCyE2hf3tHNqnS+wb7TT+qS/vBWq
	x0Xvt2usSUdJOJjkDukcTdZHsQfn/OJcFYsEX7FSHDoAzCxpgHDS3+ChP8xzz/vv8kaNYwmSAxi
	leyTHtR/NQzRCYRCWnRr9OUYMlih0Iqernmigi8RhNKUHHPmJ7ZOk3Kp+jCCtCxxZi0hRXEWZgR
	riuOAJg1wfad33r6cYU8UupyL7wQOpMyRtv+p2Fd0JxEfaCXzIcoTDie7u0
X-Received: by 2002:a05:6214:8594:10b0:923:c3d8:1862 with SMTP id 6a1803df08f44-923c81b7542mr33122176d6.40.1796844647195;
        Wed, 09 Dec 2026 11:30:47 -0800 (PST)
Received: from [172.17.0.2] ([128.24.35.1])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31269b6sm24700776d6.8.2026.12.09.11.30.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:30:46 -0800 (PST)
Message-ID: <6b19ac66.50c87877.2e2944.309c@mx.google.com>
Date: Wed, 09 Dec 2026 11:30:46 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2637596664182317763=="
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
To: linux-bluetooth@vger.kernel.org, xiaokeqinhealth@126.com
Subject: RE: [BlueZ] device: Fix att_connect_cb error on ECONNABORTED
In-Reply-To: <4091149681574bd381910733a80a2f34.3789722@126.com>
References: <4091149681574bd381910733a80a2f34.3789722@126.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2637596664182317763==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1237078/

---Test result---

Test Summary:
CheckPatch                    PASS      0.41 seconds
GitLint                       FAIL      0.30 seconds
BuildEll                      PASS      13.33 seconds
BluezMake                     PASS      183.69 seconds
CheckSmatch                   PASS      189.97 seconds
bluezmakeextell               PASS      65.57 seconds
TestFunctional                PASS      932.28 seconds
IncrementalBuild              PASS      193.01 seconds
ScanBuild                     PASS      658.20 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ] device: Fix att_connect_cb error on ECONNABORTED

54: B1 Line exceeds max length (92>80): "  bluetoothd[757]: src/device.c:device_connect_le() Connection attempt to: 10:F6:0A:95:05:50"
56: B1 Line exceeds max length (89>80): "  bluetoothd[757]: src/adapter.c:adapter_stop() adapter /org/bluez/hci0 has been disabled"
58: B1 Line exceeds max length (117>80): "  bluetoothd[757]: src/device.c:att_connect_cb() connect to 10:F6:0A:95:05:50: Software caused connection abort (103)"
64: B1 Line exceeds max length (92>80): "  bluetoothd[781]: src/device.c:device_connect_le() Connection attempt to: 10:F6:0A:95:05:50"
66: B1 Line exceeds max length (89>80): "  bluetoothd[781]: src/adapter.c:adapter_stop() adapter /org/bluez/hci0 has been disabled"
68: B1 Line exceeds max length (117>80): "  bluetoothd[781]: src/device.c:att_connect_cb() connect to 10:F6:0A:95:05:50: Software caused connection abort (103)"


https://github.com/bluez/bluez/pull/3011

---
Regards,
Linux Bluetooth


--===============2637596664182317763==--
