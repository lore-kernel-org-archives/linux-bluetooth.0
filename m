Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892597;
	b=WEXdvUclD+TzdHL/N69YX85FNOllwhgDlCQSMuSJxRcnqi4YwLUNVBMgdOB6m7SZ1Vre
	 pjtWmz+2o/udkleMFtLM/HDNoUZybBwDuYUSnPzSHoptohQJOHfK2pQ9rC1/VnZgj15hO
	 k+zOIzHu2IiXarCFztYnAe9zWLgqkeubP3181cfPP1PjqioGK08knl7dw9sL1AvAoxzvN
	 46+hrsxSE1ZrXjAB5zqPoEEHEkwdtIxHLSd9hWHIDyPIu3LPCUr6+8uOJX5kH7hoC1u4y
	 4j6U5M2TYbm2ONMIZUBU1iGv1Oumk0Bo033dK2itDSMYKNAGt/SgwzakY4rXQ3Es7MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=F+TWw9d8+hGjT32qkv33uvHu1WH/LnTnixVAVEEQH34=;
	b=sdMZ3G0b9X8pwQdArkbo2/7PtrLFNXestcfIkp5y9UFcuy9hZWSTqpdKR7b1DN37iUtN
	 DKW1PqQexZ1oZErgDHoT1L6oiWDRCjY6OdokFq9yWcWEa5s3KY4ZM1CUYpXG6wk4GtXGU
	 tf7CpfaxBdKUWf69lE8VCmjw/sj/MV3MIdA8xQOKEzIbRjGrGFNSXYI5PF+uMcQL50KN1
	 GK3HvJePiECFTMO5HcB5f1JpLjZ5DLRiV/v/1fNIVrdPxwoCuZF6htrKZE7POPWiveGfv
	 KaFCLx2HXzJJItJWuj5WXnnZEC2IS1I0/Au9Enc9Io87p9kf2LAzunIJQVJpwibnkSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbdJfKAZ;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B1C606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B1C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbdJfKAZ
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55d2d380f6aso17698611cf.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 00:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796892596; x=1797497396; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F+TWw9d8+hGjT32qkv33uvHu1WH/LnTnixVAVEEQH34=;
        b=UbdJfKAZvf6ZwjaHvEOTmi8FghjaDPrtuK4HPs0cy7kVqUyaaYzKs4P74piUnRg8q0
         kfy1YdllhCW1EG/UvqkIPT272QgjGjAwAz2ugUVHLWzazm+ofirjzKBy6zWDjKYbvM5h
         XQllW8NFnMICef7E3nc7AtVt5Q7tUZhMlirjluIBnQMNafaOjyB2i1wtURktRF4E85Na
         zyRgrSnmHVEiaXDh2rLH9UG80rzE1F4uyl2sH1hrFSS0L5CMz8nDNRLYDbkHFn3ngj0D
         rfNVst34Sz2IZiGlFiKNdZEmYYO8nX3g3PPm5ddC8l1fzspsTv3lsk7byIHTg0x7MdWw
         oc3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892596; x=1797497396;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F+TWw9d8+hGjT32qkv33uvHu1WH/LnTnixVAVEEQH34=;
        b=Rx2tEIbKae3pJ5MfY+7K+zMgpC1IHA7YEcNMqnTx5QCIazFlua3mIBkouaOMkzHjuI
         G3D7lhx9qGmN4PBzWi4DkeWNwUKxeoubgDQ9JulozS6AzAYSwvNrstglRiGj4IBKbbmJ
         tKjeNiLarYRqhoqLNqvP/WpS1IM8uufih+06UVopmDvfV1Ug1mMKQryX+a8PN32I74z2
         Dm3c96E5pEHwnR8CGcSnBAifvGYlx9BiJ+HjX8KhSyQpIocDxpXh+pj5wVK4l/iUAnL/
         FDJ/w6sXEgs+KrQWsixYnufrexef3LYPD5DHDhQo5kbdoEBN6D2T2eDSCmvszxZnstWQ
         uhNg==
X-Gm-Message-State: APuU4Z9t2lvGVo0/rZoG/A/9IkhldtmqDoYHHqavuglubQ1I2SLewnHk
	Kazlvh0N468UpaUDoCmeckCjsfyThlvjWq0h8EsXCv4AiXvqCcmKA3e23NBFTw==
X-Gm-Gg: AZFdTZdjM0DVJRDLY9wkhUWzLVWaYpdvy4e9o4I+YbZL54uyf8srg/iaCGvK6rVKdEx
	3838C9yKEkLxdYPVtAxQ4BiwjEaTlBryOkOE8ju5LiMS+fzhps320/CMta7xpmWIe/ZcIRuxlkt
	BCl+PqlPwuP5vUykamWmzwpID92JIKG2yKEX42T7dO99AlOEmE6dhVHRKGixs9qnOTjjofzqAlg
	XuUg2DoB3hYNpHhuO3WGezU8KTObKFbsUwHUxC9Nog5KKBFbVCWVqYv96LX/RxDCrsrkwqkCsgU
	I1LaVBwRljam+Fq7uwny3fe4CO5q/Z1OWGrej/7umBS7TA1fTzjApK+PaG1A0FQ5zYP/U0M2ChL
	kwUv43pMxQiQHy99iTuMUgc7Yoa+DyQd88nGEE6ZrGcl8s2X9Rj10kIDr8pO5OOawOZ/GHFIAvj
	gt6AcHiYHcLFy2FVu9DU767oK2PtUpAHxfyGCYZuiDq7j7fc7qeg0TQH8GYDls/tss4CEo/J+IH
	9eGqCi+I1enMHP+xXQYzbR/+Zer/8GxpIwAUXdRAJrOr3QezFoWfsIt2fCZAJ7tzkkG67drRLcU
	lYqKb+8ONGAGQJS+mm4xhLzzAJHg+II=
X-Received: by 2002:a05:622a:2448:b0:55d:bd82:16b3 with SMTP id d75a77b69052e-55e7daa6382mr70863281cf.77.1796892595567;
        Thu, 10 Dec 2026 00:49:55 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-119.compute-1.amazonaws.com. [3.41.210.119])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c4b5725sm42588091cf.27.2026.12.10.00.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:49:55 -0800 (PST)
Message-ID: <6b1a67b3.a9a8a742.1516f.bcea@mx.google.com>
Date: Thu, 10 Dec 2026 00:49:55 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2858448521672295189=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: test: functional: Add GAP, OPP, HoG and LE Audio tests
In-Reply-To: <20261209205037.3312681-2-luiz.dentz@gmail.com>
References: <20261209205037.3312681-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2858448521672295189==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1237515/

---Test result---

Test Summary:
CheckPatch                    PASS      5.86 seconds
GitLint                       FAIL      4.38 seconds
BuildEll                      PASS      13.47 seconds
BluezMake                     PASS      207.05 seconds
MakeCheck                     PASS      12.82 seconds
MakeDistcheck                 PASS      106.54 seconds
CheckValgrind                 PASS      256.50 seconds
CheckSmatch                   WARNING   188.14 seconds
bluezmakeextell               PASS      67.30 seconds
TestFunctional                FAIL      1111.53 seconds
IncrementalBuild              PASS      238.81 seconds
ScanBuild                     PASS      722.65 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ,v1,05/17] doc/functional-bap: Document discovery and disconnection test cases

1: T1 Title exceeds max length (84>80): "[BlueZ,v1,05/17] doc/functional-bap: Document discovery and disconnection test cases"
[BlueZ,v1,13/17] doc/functional-bap: Document SMONO and broadcast AC 13/14 test cases

1: T1 Title exceeds max length (85>80): "[BlueZ,v1,13/17] doc/functional-bap: Document SMONO and broadcast AC 13/14 test cases"
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/shared/bap.c:317:25: warning: array of flexible structuressrc/shared/bap.c: note: in included file:./src/shared/ascs.h:88:25: warning: array of flexible structuressrc/shared/bap.c:317:25: warning: array of flexible structuressrc/shared/bap.c: note: in included file:./src/shared/ascs.h:88:25: warning: array of flexible structuressrc/shared/bap.c:317:25: warning: array of flexible structuressrc/shared/bap.c: note: in included file:./src/shared/ascs.h:88:25: warning: array of flexible structures
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bap_broadcast_ac13_transport_acquire[hosts8-vm2]: AssertionError: assert {'QoS.Interval': 10000, 'QoS.SDU': 40, 'QoS.Framing': 0, 'QoS.PHY': 2, 'QoS.Encryption': 1, 'QoS.PresentationDelay': 40000} == {'QoS.Interval': 10000, 'QoS.SDU': 120, 'QoS.Framing': 0, 'QoS.PHY': 2, 'QoS.Encryption': 1, 'QoS.PresentationDelay': 40000}

      Common items:
      {'QoS.Encryption': 1,
       'QoS.Framing': 0,
       'QoS.Interval': 10000,
       'QoS.PHY': 2,
       'QoS.PresentationDelay': 40000}
      Differing items:
      {'QoS.SDU': 40} != {'QoS.SDU': 120}

      Full diff:
        {
            'QoS.Encryption': 1,
            'QoS.Framing': 0,
            'QoS.Interval': 10000,
            'QoS.PHY': 2,
            'QoS.PresentationDelay': 40000,
      -     'QoS.SDU': 120,
      ?                ^^
      +     'QoS.SDU': 40,
      ?                ^
        }
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts12-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3013

---
Regards,
Linux Bluetooth


--===============2858448521672295189==--
