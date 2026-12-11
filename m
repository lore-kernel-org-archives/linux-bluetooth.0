Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957078;
	b=Ysz+Lo0yjuruGCH7Hp2YEd5Rc7ytvtVRKwpV9C5oSFuKCST+RwxUnPiwQy/En3uXOcZj
	 98o+9n8+haLHGZNwN6atvooYvbCAKeO6f/Gdh06cx3OqWWAISxZge0lkTJwLSNGypjLqc
	 bamWhZsm0bWCSNahS7tmZ9tQlxDlFDTwsHMPJ9sWSTUSV7zDCsMN6GW3AveJDqDeYD0BZ
	 RxD7HnGRm/wRAvCePQv/1OayOkMbMlOukP6NQgvrHW8mFcFy9Z+CykPKrNBLGS/8AWX/J
	 yip8PyoZipg6uOxB+wkYISzGCEGu3QgWZPV1uObV4L4g9ugrYKUw1PHFNQvl+1j32IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=BK718pcoBO10d1MiFOS6H36VUZolxO7rCyODDgpp1II=;
	b=A54qadG9who/V+cCN85Qdp+8HpkdCnSoNKP6kLgZ+W+ePQsy/KNMW9AkM+28GmFewSmC
	 iabD6MoBeDxue+527zNVOBtj0LrfW4R9SQ2NMum3LHRwOkHZ6hOxDh/okjVWWzVGFj3E/
	 CRQ/MiyflbNX2Ug1gEBc20h6b4539nQySpGo+RL1hpjyR/vfOTjN+zlSsHymAAXxNoE/t
	 owPuNOyFPJRK3BW3QH0qVfp1sBh8qXFpYKsZ5AyuiBfBlrGp96v/LTqmXJfcIXZx9ycuJ
	 BXgmg1C4LLSxb06O+TQ1aL61Kc67Jh+9gQfcZxLO/X9/yHRqJcOJDrFYuuPEz5JyNSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zkf3LjKO;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58C2606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 02:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zkf3LjKO
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b589050416so870991c88.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 18:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957077; x=1797561877; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BK718pcoBO10d1MiFOS6H36VUZolxO7rCyODDgpp1II=;
        b=Zkf3LjKO/ykowDF5HdolQR8CmnE5R+c2HR2RSfbF/gpNgiWnysvn2V9f3fNHwLP7p9
         grvuxvGsJXqzvYVm2PU1+6pftdRhn95NCs5YdQWe4+6WsVAt+Gl02wQ5ZRYeKndq0vpx
         t95O+W1jumVsxwlh5JDPbWm51QrLO6/pZUZ80/UvRRaBJwvLfDxIi3hdDooWv1z4ErmQ
         MSNyRYGDAp9RSmu/jcU0/QxdT3Zszwp9pp8bl8tYNPGUZR6F+7JwtcglfQX9TIJLVM1B
         Oc77GsI7e7B619I904UYRuYrOw/4hWNKA0IZHQ6h7rlyFKYi29hmUizJr/DCBLPtD3tr
         3CsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957077; x=1797561877;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BK718pcoBO10d1MiFOS6H36VUZolxO7rCyODDgpp1II=;
        b=CQx8yeelet7bFQtM6lnkoOwe+Q+pIB0lSQLZedO7pZYYRGbAPBBivknx52CjN5XQDs
         rRlYb5ZWSzEFXMYzwUcp5EO/XjDwHiCo/85cyGDHaSe3+FZiCvuqYagVcPuSoXMfHnO3
         5URiB58s3ligBrJoYk6OWLKOleH7+KvdzICxjhVCknZSsSKqnegMhH77WQMqM6249ABS
         FShsskVT7aWnrjHS5QEjoZp37XtBXpu9LPaBmbLt3iSeDve7yQn8Ap8OglwV9z+0+Mfv
         qjLTFXX96LvBV9l1A3OmoWA9BVZ0n4VJCZPibfHXiJV0yfRfu3s/WTNuKeLYZbRZjIBE
         gW1A==
X-Gm-Message-State: APuU4Z+Y0bKbk1V1VJr26o5gdLC0vCOWmB1JyNWsCzKheLq81iv1XZlG
	Y2+oZrXC1QkhV1duJCJ14mpIQvkLUqWbNVm38YGypGA1JttiflmKGDjqNB4S5TlX
X-Gm-Gg: AZFdTZfk4E2xwj3FRcYRrefX3U2RJqofVJx0JnjBNCLMiRCcMMnoMEWgbYpLYbIIwTR
	Dr/jhQvfBdP3C7DaQzINn5xxG+wOPABPsGWiPv30B0SJuoiZpoySeyWWWUrDNwbdus9voMnKSmS
	DEExk1TJ/VSb9StGt1+aW/DVfDWvNuNwYWRYq3R+bq7p/dmgCGXn2wRXNFbxOOJuaYqMjZKb20S
	wBGjXkjabli6V6bYCFuTcCbvm5xRquKoPl69y/Y2LFCbXaK8fFkbQuFZl3NCBb4Fc1EWy27vcS0
	R/lgTcoGzDrtgRX5yi1ECDN7nhT5u/hOuwjP0Nymqahf/Tx9qfzDu0A8TLW98jrsrjeC/soI5z8
	I29n0IPgz4xjxe6cNClpRcTU/bNx2pKzTeyrgnNSA0CM+Eaw4YIX2TSorPBFVMMYn4p9+BpaCSR
	OpQwzlS3dzKZx0e5hATPNV71+nun3ybQpt9k7BbV0Vk6ZElaQIFdOjDrKeE9yyZYwTJ10KEKoCC
	67LWYvyxxXKqUKkIQzGM5DZ1ZC+jwdABGJTMCOLBZv82QMItUT08/chi/+iouddyc3UStq8c/SS
	bp9hZV2hxMM=
X-Received: by 2002:a05:7022:7f13:b0:1b5:2988:eba7 with SMTP id a92af1059eb24-1b614f3474cmr1244750c88.41.1796957076672;
        Thu, 10 Dec 2026 18:44:36 -0800 (PST)
Received: from [172.17.0.2] ([172.215.216.218])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef356sm788101c88.4.2026.12.10.18.44.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:44:36 -0800 (PST)
Message-ID: <6b1b6394.a99d0424.4f5de.e029@mx.google.com>
Date: Thu, 10 Dec 2026 18:44:36 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7141827240893659872=="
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
In-Reply-To: <20261210211148.3821870-2-luiz.dentz@gmail.com>
References: <20261210211148.3821870-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7141827240893659872==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1239071/

---Test result---

Test Summary:
CheckPatch                    PASS      13.34 seconds
GitLint                       FAIL      9.94 seconds
BuildEll                      PASS      20.63 seconds
BluezMake                     PASS      317.33 seconds
MakeCheck                     PASS      14.61 seconds
MakeDistcheck                 PASS      153.67 seconds
CheckValgrind                 PASS      367.41 seconds
CheckSmatch                   WARNING   749.86 seconds
bluezmakeextell               PASS      101.64 seconds
TestFunctional                FAIL      1584.60 seconds
IncrementalBuild              PASS      457.73 seconds
ScanBuild                     PASS      1217.54 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ,v3,05/39] doc/functional-bap: Document discovery and disconnection test cases

1: T1 Title exceeds max length (84>80): "[BlueZ,v3,05/39] doc/functional-bap: Document discovery and disconnection test cases"
[BlueZ,v3,14/39] emulator: Report the BIGInfo of a new BIG to synchronized receivers

1: T1 Title exceeds max length (84>80): "[BlueZ,v3,14/39] emulator: Report the BIGInfo of a new BIG to synchronized receivers"
[BlueZ,v3,18/39] doc/functional-bap: Document SMONO and broadcast AC 13/14 test cases

1: T1 Title exceeds max length (85>80): "[BlueZ,v3,18/39] doc/functional-bap: Document SMONO and broadcast AC 13/14 test cases"
[BlueZ,v3,22/39] doc/functional-a2dp: Document A2DP with inquiry and HoG test cases

1: T1 Title exceeds max length (83>80): "[BlueZ,v3,22/39] doc/functional-a2dp: Document A2DP with inquiry and HoG test cases"
[BlueZ,v3,26/39] doc/functional-bap: Document voice, mouse and power cycle test cases

1: T1 Title exceeds max length (85>80): "[BlueZ,v3,26/39] doc/functional-bap: Document voice, mouse and power cycle test cases"
[BlueZ,v3,27/39] test: functional: add voice, mouse and power cycle unicast tests

1: T1 Title exceeds max length (81>80): "[BlueZ,v3,27/39] test: functional: add voice, mouse and power cycle unicast tests"
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/shared/bap.c:317:25: warning: array of flexible structuressrc/shared/bap.c: note: in included file:./src/shared/ascs.h:88:25: warning: array of flexible structuressrc/shared/bap.c:317:25: warning: array of flexible structuressrc/shared/bap.c: note: in included file:./src/shared/ascs.h:88:25: warning: array of flexible structuressrc/shared/bap.c:317:25: warning: array of flexible structuressrc/shared/bap.c: note: in included file:./src/shared/ascs.h:88:25: warning: array of flexible structures
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bap_broadcast_ac13_transport_acquire[hosts11-vm2]: AssertionError: assert {'QoS.Interval': 10000, 'QoS.SDU': 40, 'QoS.Framing': 0, 'QoS.PHY': 2, 'QoS.Encryption': 1, 'QoS.PresentationDelay': 40000} == {'QoS.Interval': 10000, 'QoS.SDU': 120, 'QoS.Framing': 0, 'QoS.PHY': 2, 'QoS.Encryption': 1, 'QoS.PresentationDelay': 40000}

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
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts15-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed
FAIL functional.test_bap::test_bap_unicast_hog[keyboard-voice-hosts17-vm3]: AssertionError: Failed to acquire: org.bluez.Error.NotAuthorized
FAIL functional.test_bap::test_bap_unicast_hog[mouse-voice-hosts17-vm3]: AssertionError: Failed to acquire: org.bluez.Error.NotAuthorized


https://github.com/bluez/bluez/pull/3025

---
Regards,
Linux Bluetooth


--===============7141827240893659872==--
