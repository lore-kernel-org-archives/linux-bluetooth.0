Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011338;
	b=H89M7KFXoQcgyNVjIb9CfBSdt73DJyBmO1LS+mSN1GxfMuvd5h7j/bmxGCBjm5gdz8kq
	 j5+/IQwRsvIPHR025I4fuASYdctIt7NgGvNa4Px6hhp4a+tqhN6FXagCCOL4X6m+rsiDp
	 x4Tkiz903/VwZfeHofk/ySEOezDbeSFkEmmub34r5awLhn3CDSoRKTxJhYQJzXcOgKjKG
	 J3iV46WEcwn5t/S2zO6cWvKKE9b9oXtt6YXcs45kynbm5supqHU5dwmnNLc84+iSLTDT1
	 TSTSQIjEdl9rRe3vZjWXKiNzy5YbOu8+JcWi6QNkboerBf3I+K0MoUcIvqybx9pP4bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=OSr5O2Mko9t5sLmkCj+tyxh1qX/ECbAg9C3IeWhRGCk=;
	b=yUyXKRLerKlH+ENvT6P7DugNQ94pGn9o2fTlvzMUIrKiJ13nk5fkL38dZs3DbG1QOzjs
	 sIsJI9HyM2amINRQUxUIN1O/Z9gQeY6k7SzsvNFw27dA56KpP81rtaXXxHQXxxaPZHnk7
	 dTVE1bTSHCEUETrtS5FEuLlm3fH2hn2rT7kzH8so9QC0aJ+mH1BWYW7Bb0NpeoXNa9/MP
	 +wyPPJFJ7Q4kwj01VvEzzZLVaIOaBHTQ3GopzLyA/MjbgSX9fe1ua7nEO4Spd7PBDFbmz
	 jlkQYD4bEzAA+bLEijw1A2Ncja3ZceAULnm2q+yYWGeUFgDVoYqUtmVIsZytzk8szVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LhmS72/X";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2986D606A680
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 17:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2986D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhmS72/X
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0414c1062so6268135ad.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 09:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011337; x=1797616137; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OSr5O2Mko9t5sLmkCj+tyxh1qX/ECbAg9C3IeWhRGCk=;
        b=LhmS72/XAwYZu1gnvwk1f3G7RkHrayaU8CXJUfvEbiG8Ximt6xmfb4PJgytPo9L8Hw
         yiSNKD3+Ka/P51E442XffjAI0eEvZig/m8oYyuvw9K5tGm3MSU/vzb2OSE/2EC2xDP0v
         YIVbnwI1ziNhAWqulgbF0DpyS+lTYvb7HPGUWOGRqHiCQaycH29WGWh+hgy6a61KQpEJ
         UGHf+AwNUGzvEoo2rFAATwzqLSOevPjRlvQDKl+itwLaRqleiZYZIBg6JyOmNmiIsvZS
         QyhLGOMrbuB2wBoMwuFJGboU2M9QD9zFzf2x3wsevHAGiEuZ/ksDVpnR5aPe0RFG8//Q
         5YTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011337; x=1797616137;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OSr5O2Mko9t5sLmkCj+tyxh1qX/ECbAg9C3IeWhRGCk=;
        b=f+XvGBbu1BL2YeIZ0oV52sYwnwx6mVRcSWSo4BdS03SLMV9iYSYTUc2Tpxv5hC3hLx
         ixCV7FpoX04t6mu62vPe2Qa/xgqVI1ntCysv1j2zyXF6j9f39Nn2W1RfrtU503PsJfNd
         wDnwIzs62QdUk8cwBSUHYi5+bRbzriUrQ9C1/ELXdrAR3ByrEn812UKQCYQqfGgziCG7
         CyuHvr0DLTQ2kRJGG++Vxi518Z+WaCVxPE2+9/2G1R6Pmvpy5m6jj4sOYwA97qO21MmE
         n9/yv6hyJbt/QYKG2g2aHZ0d2yf+ydu9adQLk4uPT5SAQo2AZ8V0cDJRl1KuLVvX1S+M
         XZkQ==
X-Gm-Message-State: AB4q+uH3xTbi2TAb/l8ieHeD+7k1kI+HftfRuIyID5xXEaOjqjYGa4po
	x9mm+MibKM/4nLxjVwcQyIxppR5b0gZuqNvTMztGcuLxbQ6KFlOxvr2WWlntKW2eB6s=
X-Gm-Gg: AZFdTZcNWG24ENGzqGRYHKCeblZAUquXUC/9eim38IE7BrCxPGlgY3nvyp2uYCdKhbP
	3zmAvw4AAJej20QzSx8ct/KHgZV9ZyUrUi4V0fpF+R2kQN2Ci/Ej7CZpN1TflSv4tbUzRG8h5FH
	8L7hup1cO25Ae5BPzJZAxvuPKGy0PFsuR4ch8BmbCHIdUe+P2PrHcwxhEUFk0ipRPvD71KnGziZ
	9Dyq9zWl3PATQntRmxk3RFBnFOx1cQDRcYEJF4BRH8kBvKSLF9y34vffZGgKNGK68OTpI0WTd3b
	iyM0yvlVxezu5jp7RyH37+CuzwjOTqRzVXBhsqtL/J3TnAIrLZE8c8rj+cCil4G9xzOl89Ej+sf
	tAcF7J9/vo9FSmrq8Mc75z1zM1dQMVw/wqzesmTSg9GZG+ilR9cviwrJf+N6D8KhTgh/t6KxMu9
	xRmFA2bJb+0bGLzPecaIejpA+ky3TD4FU0MvLDirBNpj/fE7uqk+szAg6+7L0OH49s9YXFXvmEX
	DqshWFnJY6RZJ24aqBbhYD+RY0td+xiMYI7OSAZRVjvXOXQFLqNetkJGz9nWVo=
X-Received: by 2002:a17:903:3d06:b0:2f4:1ba7:e31b with SMTP id d9443c01a7336-2f47b4c41a3mr31994125ad.0.1797011337451;
        Fri, 11 Dec 2026 09:48:57 -0800 (PST)
Received: from [172.17.0.2] ([128.85.44.211])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97664bsm23224135ad.16.2026.12.11.09.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:48:56 -0800 (PST)
Message-ID: <6b1c3788.e3c84070.1d6634.b40c@mx.google.com>
Date: Fri, 11 Dec 2026 09:48:56 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5052274569099811374=="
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
In-Reply-To: <20261211161743.4125097-2-luiz.dentz@gmail.com>
References: <20261211161743.4125097-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5052274569099811374==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240191/

---Test result---

Test Summary:
CheckPatch                    PASS      9.92 seconds
GitLint                       FAIL      7.57 seconds
BuildEll                      PASS      20.04 seconds
BluezMake                     PASS      309.30 seconds
MakeCheck                     PASS      14.56 seconds
MakeDistcheck                 PASS      146.16 seconds
CheckValgrind                 PASS      351.94 seconds
CheckSmatch                   WARNING   315.35 seconds
bluezmakeextell               PASS      99.17 seconds
TestFunctional                FAIL      1598.29 seconds
IncrementalBuild              PASS      440.04 seconds
ScanBuild                     PASS      1186.17 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ,v4,05/39] doc/functional-bap: Document discovery and disconnection test cases

1: T1 Title exceeds max length (84>80): "[BlueZ,v4,05/39] doc/functional-bap: Document discovery and disconnection test cases"
[BlueZ,v4,14/39] emulator: Report the BIGInfo of a new BIG to synchronized receivers

1: T1 Title exceeds max length (84>80): "[BlueZ,v4,14/39] emulator: Report the BIGInfo of a new BIG to synchronized receivers"
[BlueZ,v4,18/39] doc/functional-bap: Document SMONO and broadcast AC 13/14 test cases

1: T1 Title exceeds max length (85>80): "[BlueZ,v4,18/39] doc/functional-bap: Document SMONO and broadcast AC 13/14 test cases"
[BlueZ,v4,22/39] doc/functional-a2dp: Document A2DP with inquiry and HoG test cases

1: T1 Title exceeds max length (83>80): "[BlueZ,v4,22/39] doc/functional-a2dp: Document A2DP with inquiry and HoG test cases"
[BlueZ,v4,26/39] doc/functional-bap: Document voice, mouse and power cycle test cases

1: T1 Title exceeds max length (85>80): "[BlueZ,v4,26/39] doc/functional-bap: Document voice, mouse and power cycle test cases"
[BlueZ,v4,27/39] test: functional: add voice, mouse and power cycle unicast tests

1: T1 Title exceeds max length (81>80): "[BlueZ,v4,27/39] test: functional: add voice, mouse and power cycle unicast tests"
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


https://github.com/bluez/bluez/pull/3032

---
Regards,
Linux Bluetooth


--===============5052274569099811374==--
