Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124582;
	b=bVAdQrZsDNbDWn3rJrtjwsKzXWafD11gSr/nAVfAuqm6+5klIwcWXd2f1EsK1agC4CPZ
	 nHnxssL9ggrQPE1844MpQjekjZW9VzBZAVckUQD4JGvu6NxYn1haqLz2PjjmanXp3gMt4
	 Q7EGcIb1clQVXMrI1/kgQcF4B9YgUmsQezSNEsfTgCkgC8v8jLmV7QEDZdKaOq1VScYZr
	 9elEYCer7zU6vZAMccdRzeCz3fj8mI5Bkt0Q/W0S21K4k/UwyqribUkpl+WXLg9NEEdF1
	 SrXYkruqg6UyrKVmNRGJAzRbyT+c+hXF6rPSThuE2iMTzQfsK0MHpfDtFIZtWcf2YMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Gqjfggeu9SnWGruEslP1Ejjl9tDQh0xxsBcT0HZG/Sw=;
	b=WuquaunMIk8rUNZwVBZmmXtu4Q3zKXUR7D3/hYqIoE13xOeEbdd8S3jukL6Njm72iCcq
	 1HZ3Dnw11ZDKQP8LU4g36JEoaAf9U8oedb8xEo1/4B2yzrxDtjm/ZpfrIKjLvkVYsD9Ds
	 hKIpoIWOnx9zRvtneZLYObPk9pfas06kCMVYn+DzmcIq5Z2lD9UyF6NX9yj6AYlkQp0rq
	 XZOp75C3XumKFAzSFsNXOVdQfOPWyC0uzfLZNUZ37iqVn0ffp+fdbaIwWtLiSM6SiI7ne
	 RkoRGodwnEPQcgVdQ7CgRc1Cx3gIXGHmFn1Lk2uHy64SgWBLaAQXpQgESATIe6BVTOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0VvHY2sX;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A05606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 01:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0VvHY2sX
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b6202bd026so188517c88.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 17:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797124581; x=1797729381; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Gqjfggeu9SnWGruEslP1Ejjl9tDQh0xxsBcT0HZG/Sw=;
        b=0VvHY2sX+/naqcZKz4e2rAPHgsj2z1UX6yD2C/FJ7IzdB5+F80RqbZE/pTX+Dz4ss4
         IjJMZLokwi1KjUGn3f4r9w/tD3mAPiZcPavEdgKK/ymUdHr6Tm6VSXptsmngSsvw1VXI
         m0LMXqMNzmU3JtjJ5nzeXAoBLIb+DgRyL68jxVVfgHsDNN++WAJLgR9+CV4q7FTWulwt
         PV08G1pu9tSN+GEjH66ZnluIQsmLPfo5RfDX7lP2AKL9AqUTFPafddblftG0i+rUGBIJ
         zD6KrcM8RZvF9pyRhHz/YmFdZxLZkZHmlwOUM72VkYkFvYDFFhZT3PLAU3l6ECO9VOhF
         Nu2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797124581; x=1797729381;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gqjfggeu9SnWGruEslP1Ejjl9tDQh0xxsBcT0HZG/Sw=;
        b=r3APryESwQ2SgpkiJS+VRVPcp8q+oeiDkJvVHEmXzZcAgDZY0c27LWNG5MnFSeWzh8
         Oa3eK1e3uGuJlGJSLLT1tmG0TXw33PCG4/26hs862k1tQdV2cKcCVqeMnR+xIrbBWZgo
         h0tqYv68bw3+2gF2eD5VCKzlpD8HuvHcPcFHu/1fILP9ojbcyjeUZzKAKJOc4Ng6UPIS
         oMKjKiyuwisjZ8fBaj1/lLWeNFhuBY6/sJtO4PlTb1ka0TIuvNrkIngs72LM4p/YvdRv
         HgjfLIybXtMdiCGr3UKabIIFlFGmw4wYs68rosKglVgE7tDb2qRMY9J8IkKR6FKzavZF
         hQRg==
X-Gm-Message-State: APuU4Z9k03YYw26ZwQRiV1lqj+m9J7IcCMv29LPVtAwx7YvDTlrxY6ua
	9LiG2w3G5tEukno7l3YAenSw4juUghPwDNeFw9T1TPYSLHoDy6JYWUsYWAhvag==
X-Gm-Gg: AZFdTZcmlmYliHrhurFl39NRSGbC1ZnYMDSjy/Hny2VxvP8WZkCuSnf03WClPv+sw6f
	Cy6wg2rtAn4vPWaW+0qu4+D2gCjJftmzdj22pwoo9+O38LCAGB5haHFcOUkpqSbbHCdsCsClUU6
	/twaOTo4X4DOxY6Mg1dgKVzG7Z4O8cKWrTB4TrwGFMSDxaBmYkNQ/p3kOeo3e0OV4J8Nw44WhFh
	sk7t7+6M/ddxZ3/LySavUOoNxrN/eIw9IGD29VMz5exlsUQFLO4ht2530pgDrX0Amh2kpOGWyIO
	baaj+UMondyVbvgm1mWzjA4xlXp13j07W9MFdCK4x5uEE4fdiVJMI6S3J4jZvViLCe/4VUsm/oO
	X2tvVqmzqheplLFWmvBWUKAegObmwX7tydubipe9wrDGbwXf1AZ9oX9dg6lHZ+mdTTij+dXWk4F
	l/fnXWvDb3cbYSlln/f4+JxXAZiJsjspYVGNv3DpUdz8/EchZXgDa7jAbt1B1EspjxJFDAr4A62
	oNrjOi5TUMGCqaKz1SZrUHMO3mA2lEWXhfKEmBrOFCWLioIj6EQdOCOdN1bQQ==
X-Received: by 2002:a05:7022:b182:20b0:1b6:1327:be4f with SMTP id a92af1059eb24-1b62114eaf7mr2485443c88.15.1797124581413;
        Sat, 12 Dec 2026 17:16:21 -0800 (PST)
Received: from [172.17.0.2] ([20.169.75.145])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62215cbbbsm9942615c88.12.2026.12.12.17.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:16:20 -0800 (PST)
Message-ID: <6b1df1e4.5bfb57e8.b8332.6b75@mx.google.com>
Date: Sat, 12 Dec 2026 17:16:20 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0515535033524127417=="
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
To: linux-bluetooth@vger.kernel.org, will.burton.linux@outlook.com
Subject: RE: [BlueZ] emulator: Fix RFCOMM data length encoding
In-Reply-To: <FRWP193MB27602CF34F84E1E3AAFADCFCA2522@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
References: <FRWP193MB27602CF34F84E1E3AAFADCFCA2522@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0515535033524127417==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1241046/

---Test result---

Test Summary:
CheckPatch                    PASS      0.35 seconds
GitLint                       PASS      0.24 seconds
BuildEll                      PASS      18.32 seconds
BluezMake                     PASS      282.23 seconds
CheckSmatch                   WARNING   276.22 seconds
bluezmakeextell               PASS      95.84 seconds
TestFunctional                PASS      1154.21 seconds
IncrementalBuild              PASS      284.10 seconds
ScanBuild                     PASS      1073.60 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
emulator/bthost.c:718:28: warning: Variable length array is used.emulator/bthost.c:719:32: warning: Variable length array is used.emulator/bthost.c:972:28: warning: Variable length array is used.emulator/bthost.c:1006:28: warning: Variable length array is used.emulator/bthost.c:1007:32: warning: Variable length array is used.


https://github.com/bluez/bluez/pull/3038

---
Regards,
Linux Bluetooth


--===============0515535033524127417==--
