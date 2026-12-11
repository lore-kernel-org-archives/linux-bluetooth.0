Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009495;
	b=q8wWCim7Z68ibhRd/NEB+9UzW/FMV/PGOxr9C3cVkOfuvx0LWYooS7VOcsS+t6p5eqW6
	 xZTiHeBOWSl6Tfjk6CDDA4DHOsRco/KviNehDHnQpRuFoymssGBG4iJKLH6a38wTII0lY
	 nOHhP5lNJOjUzEWrCtZh8tqVflSFw9oESfi68W4q9lp7Lgp+qTS2/tgjXcwwvSFj58KG2
	 E+KUY5wFYRfkxDTneR7QgLkuUp0d3fn2EiIMl+VOXf/sKH2SKcVfArU0U6g9tA4st9m/m
	 wi0dbBjd49Z6/+TqGAyqsZ5l3hDyEfaguLjL8dwI2jpCaMCl/NfeukgGTXBxJ3Giosw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=q/pqOcfJfO+Ewe1tR9eL2DbScfcdYzy/z8Fd3Yom9pM=;
	b=eCIQ33g7RbIlq06824yXjac/+6FBT3EKat55ndsVA2PulrIEM7stQVgreqETWZqTZ+vK
	 0iVq7ZBf/gCQJR7aFB3zSOvyG0FrDTLFrgFws6Yy+CAFAo5eaH9HNrzU0rHNooqXmPXRp
	 ryPwp08nnfwHd0eeJ897BaTAd7ZZ96fgDSLAArN5z5zrhILtF2uHdDdhhRU2gLJlMDc5z
	 92CDKyOU8NpNg45Vwf8ATNBt+uOy6oY+Q3y5X0sXsgabbpQYKuEcUldwoClBhybawuUWw
	 stJOHw5/r9i3szK5siMdAPDBPKb+y7WhiuEMIk6CKpb99Du8VEZDrebioj+iOiyIVOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gU1Myv3Q;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D51606A689
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 17:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D51606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gU1Myv3Q
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso612308a91.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 09:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009494; x=1797614294; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q/pqOcfJfO+Ewe1tR9eL2DbScfcdYzy/z8Fd3Yom9pM=;
        b=gU1Myv3Q5KZpZxNTUtG7F9+HtF989D1fw5yhUCeTtoczqLS0qkkx4PoEs6ZfAlpAh3
         /dv2D9YHlqyB4YRKXCrYhvXAOAzjJtHjKw6IS0wzavRtu0JEI8lUbVftg/klVBne4BLD
         CSvyzH5Eh1r7bgQrxQvnAQzqjgiMIPGSry2qH8XFxe1/+30em6EF7eIAg2ermCqoxThK
         oSnXD5j6tKaZVruoIiTFKC7L5odyfPSRp9pdo9BdpOLl1pVUz9salTmbYkpgfQalxZY/
         Uhxg+jkVpvSlwzoJNd0iPwWJoiKwVtYO7xabTEeMIDXW0SEcZEqeBUbNKZrGchkJTks+
         PFnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009494; x=1797614294;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q/pqOcfJfO+Ewe1tR9eL2DbScfcdYzy/z8Fd3Yom9pM=;
        b=uWds/evO/KgTr+fv6ZaRSXdLQS/F/GurD6E6h7qs+LWKs4XkXXpFLPIngAgJ8qJfmK
         M91gJJhF1+PZc0r7TMNVUc2Gld7hbV6Fimq0EOwsxKumslShTZAWOt0tEAGjhQh1MbwO
         Ni2Uze9VGnDrtSDviZ6XIEHsnwVorhNABPRvdiDmycQdWSnSXAtxixaOT5hL5Olsj32r
         uo9m38KQ03NgF9fQnIlZB7A+B/zaXao/3yjY0vvxf+P7tFd++YRLHKwqo/LhOIPdA4iN
         GMF9x6ZBo6LtcuaWO7Z1geyL2KoUSwPhiiukfqUJ4PoONdW3JT+dJNPP7go3dXS6I2Nx
         x87g==
X-Gm-Message-State: AB4q+uH/7rblvMmZ2gAQ4shN5Y0Ie97KjChSKI/b0067crJXoMef5/IR
	KbQAOD+nxwI1WtQy/IZT2NTuKdnhjD2arNSIOKIVejv90k22PDtnF7Td6L0XAarZ5ho=
X-Gm-Gg: AZFdTZcINH/DGKVZpphCG+b9kAPJKuuoXcv/7XxdK5HWW2BNUTavPPniHSQ1CR8vejf
	00XMRwh9yQUB6RaE5BbOE2sZ5T7Ck1EWbl2vBmMBzDZpWWpAR+fTDrCwFfPlEQ+VeEfvnarPkpS
	C5o/u22YIsDBS5xGlesT00gwAnHvgNCnR0iXq4gZSAakGJXaEy4o9M9xjpmLmR3ROZLbsF6dRpr
	MWDLvcfrVyIhXeA39fhQupHdTXc/71rWxkl/5aFH5TBQQIzrzv0zNhQBy5bHpk0glKa4UrItNuj
	SFyOXIg0dHbyoYbBYGrdfGolv5Md9tSr2lW5tfJ7ligOqAGAsOMiLeRGrUlrsCVuQOpzY+nWhY0
	sTOIa+cVEGKjKT4Bj+6SN2YAUC7EiBu+viaSs2fOLL5d5+BeOPWWpf26NCroxtLSp/xFTO2+H6e
	Dtyn174WzbmrJUmU1tL/jpkxxKncFzwAeZJJW+a/VnlHEhlKeM4lE5wmQ4S2TG0SdFCcqkjc+5z
	Wc+NuJX5NqbnCBsv/5YeD3k+Jo0xs7d88XKAqW07hiahIBCmxCvWfPul6l5CVko4/oNuBQRHCcB
	wUfc+NHqoXGSROKbdYZjaXN2Rgmu7bt6uEMISIil
X-Received: by 2002:a17:90b:2d48:b0:3aa:f2c4:12e9 with SMTP id 98e67ed59e1d1-3b8ba1c5dd2mr2991415a91.3.1797009494012;
        Fri, 11 Dec 2026 09:18:14 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-133.us-west-2.compute.amazonaws.com. [3.42.157.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f04asm4512152a91.12.2026.12.11.09.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:18:13 -0800 (PST)
Message-ID: <6b1c3055.969afe5a.7632e.cd2f@mx.google.com>
Date: Fri, 11 Dec 2026 09:18:13 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8337968014596509594=="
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
To: linux-bluetooth@vger.kernel.org, hadess@hadess.net
Subject: RE: [BlueZ] SECURITY: Update security policy for recent changes
In-Reply-To: <20261211085830.38120-1-hadess@hadess.net>
References: <20261211085830.38120-1-hadess@hadess.net>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8337968014596509594==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1239597/

---Test result---

Test Summary:
CheckPatch                    PASS      0.16 seconds
GitLint                       PASS      0.15 seconds
BuildEll                      PASS      13.54 seconds
BluezMake                     PASS      206.00 seconds
MakeCheck                     PASS      12.78 seconds
MakeDistcheck                 PASS      102.71 seconds
CheckValgrind                 PASS      253.49 seconds
CheckSmatch                   PASS      184.41 seconds
bluezmakeextell               PASS      66.55 seconds
TestFunctional                PASS      960.73 seconds
IncrementalBuild              PASS      203.76 seconds
ScanBuild                     PASS      685.11 seconds



https://github.com/bluez/bluez/pull/3030

---
Regards,
Linux Bluetooth


--===============8337968014596509594==--
