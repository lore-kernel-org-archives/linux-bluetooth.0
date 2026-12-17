Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531001;
	b=mQaRXl0zDlo6hYi2nY5hYUAT6G0dwuIvYXqzdnfrF5F8y6nzMOL1H4h+mwbvzgI63Im1
	 +Ogbg7Lasxm0iRGqXzhfKdwrf4MSa/2DPfjDQ3mfHcr+BjraxHVRDwD4MVQB8G/EhnSuw
	 ygwUjyGfkOOhgtA0iNxC+s4xnRNwnCYsM3nu1p4UAvfgzG0yzTG5PtcsCDV1RqmSn82AR
	 btuaUH0hhSLaYSSzUOBrH0CENAYzlv9CUKkSATuBybVfFZUlbQcf6FFLF0c6I6LfMrJjA
	 td3L2G5IR7LJsRj2fDZ26xXwe3RRMDiB/cg5WeOLlwLTN1Lr1HgGcKb2YHnpzTvcGEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=CYXkLD60Nznmnq43WPRPKYzGC5a9cKiRuL7uNW3Yr50=;
	b=TjOSeoLenMlxcG3gCwEdFCuCxucd/4u2DyaUAOb0CmbXDsTspD4ar7jM1TLj+mkON6Ut
	 n1CCEcpz4mtQHGDqg68tY/cX43oAHVN9JLG+8tQFOC9SrMuxPInYNLPbq8ZH6GoDOFZ6K
	 9Y7VxUNgxlaSSDSa3QoohslESDdzm6ZMsCdjJV2A0xne8QuCMqFv+56H7jAeSxiqE5uP0
	 KR5Q1A/YojzWHjkoL1tcbUUWTku7Ofy2wialZ7oO80dtzNyeMlXbwc0BWm1tsiKa3ps7s
	 Do0bDHFupaUHobXt8B8TAZ3bBbsYGO+BPAMd0HOnFuJr7Kh1zIOsVx1xYKG252v8ZXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rddX4VKq;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D4F606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08D4F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rddX4VKq
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-50dc85a6d9fso329945fac.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531000; x=1798135800; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CYXkLD60Nznmnq43WPRPKYzGC5a9cKiRuL7uNW3Yr50=;
        b=rddX4VKqPQ411z/44SPRaxiyND0a113VoIBKlN2NfM/UxDdFJpcPbpOgio7PoWuWs+
         lun7a/CjJhXAOXXVpb7gfmsy0kzAYmyqcI/y0/LFm8PMmnUgFRwmG70khbTmyCwXsFBq
         dlYLtqPPOKW2MHG359qQ1sAtJHfc02JFmZp/gg/ErMpA0MBk5ZqUPeCdeXqOOaqBgtgt
         kiEGbY5YM4EkAVM9Plz5zXw1PH/QEGiqh0s1Wq1VEjWwX21+y5TMD/PFtCQeE0zKuQrE
         NLK0VhROozRUWDc+AuCXlY8wzY5y1by9t2Srr4mxGXrK6GKNJ3ON0uky4QHs20agL79+
         lQlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531000; x=1798135800;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CYXkLD60Nznmnq43WPRPKYzGC5a9cKiRuL7uNW3Yr50=;
        b=ZPTlIqgrZqq8qF2f7lePwPYBy/ILxb6jsmglmqtCsdaXCMLDyUIkS2FUHdV6ULaPGQ
         DwEv0MbsA/lcJxF6AspwThQqFECntn4gC4YLWzXmZwpcFxVqAWx2feXMH0kc4FIKVN9V
         jFn9lJGxajUYme8/K95ePJRVb+9poVoXPuBoYws8Pgc3jLBQWqYSNgAFWBUVSVsPU312
         IRsN+JKTjhd7nxy6LYYNKmpMm/AreXfcgRwi8lxECSYSPSJtNh3UH72bA/3THGdEPU0Q
         nMYfwyGY0tqcTYV9rZJD8FXpewBs7WPKBEzBxtgqKhiJKQNSn0VvwrBKtP6eALF65cX1
         wfrA==
X-Gm-Message-State: AB4q+uHIz+zciRT3sWH/UEgGR7y9QGUVHrvbznRcXE/Q0adLJjFgwKqo
	Rkrr5f7nBYy3qJFq9GsT+myS6pkJgWobyGUxmqq6o0Z4d7Sb3JHbQASufdY12w==
X-Gm-Gg: AZFdTZf1ReHLlHJrS26uyL3220u2GA5CNjA/2KQj3jiPlEcvx6NSYvOquXo1dSigpnP
	TS8IHcYQPhsumhIUkeR3p1wcYKT1RnzaNk0IlaLOX1UljTbZVLb0OvGzQFZ4iF0jYwNO3EBvvV0
	AMXoXB0r/32AoJ4Qt1E82c8z0ZAipJQrKA3ebItQgqDTsk78/se00Z/bWVpXMeDeWPixBo4kZih
	MumDS0vP8688lOMfQW1Gq2xkIayjlJoX46YR1LmFBHyhaFMlwcTHE8o7UQWcW1U2PNY3ZyF66tO
	yJ/A6eQ8X5/WKjfbYJHOWogH+6pQ8sQpc7K7quUF4qztKHP5Yfd+Uil4UuNzS8Xm3wYTVL8kq7c
	F6QHB1KYHJ6vqiAUSv0DOK5xaHttQoetaPg1Ac0QMwku54IHdI87M0CrylWeu/7EhS1i2fE8D7B
	H+bToOX/8Bv9oyWRXy1T++gCG1x0zF+jaRhDMbwiB0Y1C24etjWh/czti2dqbFPdedauPsGWiVN
	/gRSDdklNKvqFFwbJqwpghqEW5ip1FutAPqVvdUCb5qzvTY5c7mD2v9sl2GdU2/DrqC7Zc6YoIU
	iLLH2fflng==
X-Received: by 2002:a05:6808:c1d4:b0:56a:7702:b341 with SMTP id 5614622812f47-58272b9c1efmr1989528b6e.68.1797531000005;
        Thu, 17 Dec 2026 10:10:00 -0800 (PST)
Received: from [172.17.0.2] ([135.232.232.65])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043cf5f1bsm7214075b6e.3.2026.12.17.10.09.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:09:59 -0800 (PST)
Message-ID: <6b242577.2bb922dd.113af9.5525@mx.google.com>
Date: Thu, 17 Dec 2026 10:09:59 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1223144008700060205=="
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
To: linux-bluetooth@vger.kernel.org, cochcoder@proton.me
Subject: RE: [RFC,BlueZ] asha: Wait for connection event length requests
In-Reply-To: <20261202160403.226082-1-cochcoder@proton.me>
References: <20261202160403.226082-1-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1223144008700060205==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [RFC,BlueZ] asha: Wait for connection event length requests
   Pull Request: https://github.com/bluez/bluez/pull/2964
   Created:      2026-12-02 17:08:25+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============1223144008700060205==--
