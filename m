Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499897;
	b=M+20ybgqPKeG6OrxGqHhQkF4uEWSUbrC6s1rnKcYlHuCYea8Oz9nuLppYMtyfl/3TXgD
	 cwn8Y2DEEX6+GsalD92ndRn2yZjIKJJEZYECxxi5qGWz0anRaREweAfcYhGrX5MHBpTkn
	 LqOJzEiHHu5sc4/rrD15ao1RLV1ELDT+IpG37BtKYc3Sl3aJVBUEXnHo/S4uO4Dv6nAli
	 Z863iwG1+A2RISYugwxSl3aZf2++sqITuJXIgYhA7WiKebtrX41m4F7x/l2HWK5I0dL/s
	 lW02vZCmzGnybcMbaUhP4ZeA9isi3ClsIxHJExqJx7iW/lqcKSaW0O/ORNV+D+g0+YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=XXpoQ0UENZeGXhszIXzFJcInTxCHMnOjK9RCWlVCMaw=;
	b=Ic2GzbtpaT4jlUaW16pTGpWKjqmDqvYJfJnn4DAwqE+zbcEfQZjsisHub5fV6xBb1F5z
	 hyN2LQwEK5XplciWMXVs2X+TBeaLtkEc6ZnRHiScrJA2qgWYleMFJAvcGFWleevgNIbZJ
	 ID99gZDgLFJ+zsiChHYioKehZKa1tYvfSfb2Rph9bZ31zk423yput0/uhortrWX5ILPAD
	 tavpaBzOD9shEJU/tBLU70EJeNqnz5Sd1MYESmfAoFb3TWvIpi9fC5sc1kRGmEWKnzPQV
	 eHnUyjlf722+/IHw4Au8c/y3/9Kum5D+NgXfl3VrvEY7eY29jV/MqIt2SglYU+uTFNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Uq/twpax";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7B0606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uq/twpax
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so258443b3a.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 01:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499896; x=1798104696; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XXpoQ0UENZeGXhszIXzFJcInTxCHMnOjK9RCWlVCMaw=;
        b=Uq/twpaxu+gUXEr/4SI4eJIPez1MWiKFnnbAZFzv0I7B8KKcGKFm+gQM8GqrpBdrC2
         GnM921XXDktBP9AD+0LTB+3VJr0ROdmn7jBCs41s+a4Llap2Xlwp4DYfILmxBh26fqs4
         QSM+wIYFhr6KZSVu1gcoTYs4KFw5tRhC7NfqqQNS/u67dNpsXmZnXqXXWfHa/HLdwpQS
         gl2DUwaIyQnnUjJj0d8WCVqjrjBP9m/phJ8dE9xlgKmEEqsY2eDi8VL0ziJdkxtTZV3f
         kwA6WRr/82pbU6KTniyIIKNBgCDDUW8c4+dg6ABi2QOcMLf87hB20Ip3/DuELTZoOBqo
         RwRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499896; x=1798104696;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XXpoQ0UENZeGXhszIXzFJcInTxCHMnOjK9RCWlVCMaw=;
        b=Ny5kKaClDRFBFyg3fQWonqE9E5J+GyMNesScSh3eS+wBOsWWEpYhY8ECACTnhFmrEo
         lBuFpzX7C9bIza+aczmDlfBqFfZrf5RN2zJQEFDTWMICSq6jWDboy9tOtP2CHln1JtQH
         9btrJGvpHXDoZQQPtJAgKxHReZ9WZj152UxoyUWt0blpc4uSWrx5bYKHuvHi62gfm1WE
         LepaL3BlznsaAemHqIGh2GQjEmoLWszj/MBMDQN4EGzp3rtjfWFSAY0wq/tFPl1wcAjJ
         owzgFBrE62cHo6SkubwoJpvbTcNW7sXkX4J/GMMG/DocEI5/HKmzaVI+wXQXiX3pe8C9
         WY9Q==
X-Gm-Message-State: AB4q+uET2B4utSJxXLPNS5eqiTGCWyfkXmJd4dQK0cAa6p2MN6EkOrQ0
	dqRf9qVfXzvXjy4Teu+FKNkXVGs7WmpTc280ZTGJFNKbaPQgAr33fBO+n5H7Gg==
X-Gm-Gg: AZFdTZevwmcEXFYV2vqUByn4LoUJFQY/+4iqxbAP9Fx+QYy2WpBlD8DfYod7YfF0504
	Qw/cp/gTavoQWWuk37YEEXLvMnSgwPFiCj1FFLlikGcZK0dybNxtu4CA9bilL/eso1kwrlp/1k3
	SCvUlVbkpcxFVu6Bue+Z1thFhoWg1fndLsregcTbssUzcBhUYaJjLfAArUVQYtJp40E8zxJZ3p0
	nyqo3HFIRNKhRHrgbX3ZosuJbtt6UcAUOPpm5/f9pmTbfjuT7UABqksAJiGR1BJd3KFheflxG1E
	fc9X45Ch/7/motGKT+h/E0HPihk3cBdV9jroWfaL1BPAzq3AcLKHOJjLUa/SkAdwRFYvkbJePLo
	3JRZdEww9g3A5czGLOm7z/Tgif2NlCrA99NOCtPnUmYNeJ/DfFbQGRFEJqQI5VTACAC51HsaPFI
	NCEeQ5FMsh03mKmjA0HvgZuFUnGeoA6PoubKvBL6rg3JS6MGuEbhxuBPXdisME+8iqOkXoRnU+x
	r/sJlQQIBtHnGftKN5SHKodFtNNnwgLXEAfPITGN6oMX8ZZ7h8MWDwQ47T5TlVszUh5NjY2i8xV
	KE6JqYcOCDgP2neh/3TWmjuEY4zimyhQNcXTePFzpInisKA6HSGQjeAPfX2uWA==
X-Received: by 2002:a17:90b:2dd0:b0:3a0:b312:1fbe with SMTP id 98e67ed59e1d1-3b96fe5e30bmr987582a91.23.1797499896190;
        Thu, 17 Dec 2026 01:31:36 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-144.us-west-2.compute.amazonaws.com. [3.42.157.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm6812501a91.12.2026.12.17.01.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:31:35 -0800 (PST)
Message-ID: <6b23abf7.b0cbb058.125416.46eb@mx.google.com>
Date: Thu, 17 Dec 2026 01:31:35 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3837585051873720094=="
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
To: linux-bluetooth@vger.kernel.org, qianywu@gmail.com
Subject: RE: Bluetooth: btintel_pcie: Fix PTL DMAR MGAW faults and enable runtime PM
In-Reply-To: <20261217-btintel-pcie-ptl-1-1797493497@gmail.com>
References: <20261217-btintel-pcie-ptl-1-1797493497@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3837585051873720094==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1246343/

---Test result---

Test Summary:
CheckPatch                    PASS      0.78 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.31 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      21.04 seconds
CheckAllWarning               PASS      24.02 seconds
CheckSparse                   PASS      25.93 seconds
BuildKernel32                 PASS      21.30 seconds
CheckKernelLLVM               PASS      23.16 seconds
TestRunnerSetup               PASS      495.02 seconds
IncrementalBuild              PASS      20.81 seconds



https://github.com/bluez/bluetooth-next/pull/1401

---
Regards,
Linux Bluetooth


--===============3837585051873720094==--
