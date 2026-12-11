Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008848;
	b=cwMMTisam6Nl+8gqVMRDB2Vtbg9+COTED4Zq2umcFP+T4VnxUTNs373vlWAvxL3mCD3p
	 JNb/OWhYEWOfGwM96YhnbUcoB06PIRFm0uOJ9EIY6TPKimMo0Xc8SpOh+aknYYDxlzM4E
	 vtJhYeRFfSIuR8Mw0fq97kYZlOiGciytp+l5Rl15QlyMJdpCKaIMoSRb2VTkc6XYwe0Sn
	 X4yeKJPV0TPOZYfRSV52+Q61COXIrwd0X6nN7EICbmBG04oup/zx1whSbPKIrsQOM/s4q
	 s8h1muvxaBxeKs3IMbjgb/YikhDffUuNU4ruMHYJ9ELnSHgAbBhJZ0Ilqhi907/qs8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=KX/P7Q7sVNEkS58kL+n84LTnk2YtPJ64szZvjwB8hnc=;
	b=QbYf3MfdOQ3iCOkWJE3mhYqslcO0qi0aC6vi4qqGZcd0iEuDWRIxyJXoHP1yU8lN2YmT
	 uextslPBOQOXe3eDfxfseSAOG8s92jKxdFkVO4aTUjnzEDHN7/27h4652zGgzEos4KjnT
	 yRoHbAB/vJoh6phQFV1xuiyrMLRB/mM78Havx83eXPGN0xw7LM8pBx+7AMwO62Mf9UbKs
	 79EnJQdCFnSsXq1Sa03YEDmggkVvu0MXCm0xF4Fh9MMDnVp9Ex7hRGXxiv03cLOOMcyuw
	 S5sdPo5ms47gMFpStEcajVA0ebJwmqLQoNLrSAVjERxLq/Mo+uujMpurr0QMRCT10zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjHl13Hn;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2583D606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 17:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2583D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjHl13Hn
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e156fe905so619427241.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 09:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008847; x=1797613647; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KX/P7Q7sVNEkS58kL+n84LTnk2YtPJ64szZvjwB8hnc=;
        b=TjHl13HnE+IoGNdfc2FvkDzSbNo4A3en8ajeY9vkO9doCMoeqjrrEYwJwswtabkzCb
         /pgM8hTMlbl7iLOff6qxsdRhqHDkaCpdOzaal5gtNiA+Tt+G5+newpQYLsIYDpOi/itO
         IX2f8R67/x95d1oqjW8orpLAPvBBzxA18Wxezl2PxP0GVrZUlbQxNn/laV/OjIIYJ2ZO
         vZ/EoU8jJUoorRqeqIoIcOkREyV1v6DRu5fhY5LZAxnhLw6KL3isuEBN6L8WfvHEC7Ws
         0PjQHR/Xykp5vDnG5MgfWNPQ8g0QAaQ9dkI5xjtWzZ4yVxDkkUxbOluImOGuzUnpPj+O
         /Emw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008847; x=1797613647;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KX/P7Q7sVNEkS58kL+n84LTnk2YtPJ64szZvjwB8hnc=;
        b=KCUDbVXGNfqfoBhBpcUFUgh0RyG4HFJourQj5x+9zW1zudaT0/naCLLfzjY8R9+UOT
         1IbLqFNVdsUWji/ullm57OO3UP4BdshLQ3eiuRFIR8YGLSSQBmpRUuF26x3S8K3mp6gI
         rJ20WKNL+DG08NuRPQYaRiGhDmjCSwJzewLp5E7auJcGkG9Vgey2kdnqbR3W4ZY3ec5a
         9BzzWjF3zMl/JEyJRjQpMvKBJGeM9X58J5VBk84XuOaxnSA1TpbtkgETH4r/OYK2dbFc
         baUSn8wx/MfNjmpNleW+oV7+E2CkjUt1NnkV1ekjaTQwNCxPemXcMXuJYLtmfMkvBoFc
         AMvw==
X-Gm-Message-State: AB4q+uEB8wXXVxQUfD7SPOGPMBq8JS06zzBdd+3GLOqm/xCzbGJvG1o6
	9l3COjWTb7YIb+jCkdLEe6d0VTP6pgVNmu0QZn4MiDOl3H83lUU/UMc2zzYlua+u
X-Gm-Gg: AZFdTZeaTgFriDTWRTTDTzYlpXRf2M8xYx9IkFVRUCUdTl1u6OXS/pssW7LJ8xCmejn
	HjhBNkJMAGjJcDGZVR89aPO+ZeQtCWUrCP4QQC3YFI7Q5glppPqoKd7fWicnJXod+GKOWGzfuVg
	o6minoTrdNaMRIqFexHeVqwsvohBsyckpydAugQiclyrLQxWGe6XRavXHUQSKyJiSV2ybuPRJFP
	8q+mTtGybgdPdVb6xmB9YzvlhM8kH6sioid0xEustwvjdBY4b0Up4I302FBxHW4XcFSSnFQMclT
	4jbRvJcXtz3RnJ/dvkRnlInZU1+vB6OwIA8ZVNHLyZLa3eLXZxUBGJfwqLzZXKuGlaeFNFcyfOK
	itNe5nAXtmSdR9Oqd/ZUS/03W8kcOHw500HMHXF4VWn93JcsOCV8tGNMfTnjm+I5GVTKU8K4ulx
	Ovi5BOrBX08QglRK6i8Mu84cBQq3xewVVJ5+z02KlWgtu4zSHR6vam9GUQyHhjc2b+zuLPPMYpj
	4LNr01n0+93h5gs8s7YeLiWYBnpYR8/bv+um+hCpp8G+/EchWjhade5+Hgizw==
X-Received: by 2002:a05:6102:1612:b0:7d2:7c63:5a12 with SMTP id ada2fe7eead31-7db77d5b2a5mr1201660137.41.1797008846945;
        Fri, 11 Dec 2026 09:07:26 -0800 (PST)
Received: from [172.17.0.2] ([20.104.159.7])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d320770sm1095715241.11.2026.12.11.09.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:07:26 -0800 (PST)
Message-ID: <6b1c2dce.6d964d84.346a32.337f@mx.google.com>
Date: Fri, 11 Dec 2026 09:07:26 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4796429699671664832=="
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
Subject: RE: [BlueZ,v2] device: Fix att_connect_cb error on ECONNABORTED
In-Reply-To: <b08c535ceafc4ac8a887a0381a8e3ce1.1428210@126.com>
References: <b08c535ceafc4ac8a887a0381a8e3ce1.1428210@126.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4796429699671664832==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1239200/

---Test result---

Test Summary:
CheckPatch                    PASS      0.41 seconds
GitLint                       PASS      0.29 seconds
BuildEll                      PASS      12.91 seconds
BluezMake                     PASS      168.69 seconds
CheckSmatch                   PASS      174.83 seconds
bluezmakeextell               PASS      59.48 seconds
TestFunctional                FAIL      910.38 seconds
IncrementalBuild              PASS      171.46 seconds
ScanBuild                     PASS      581.29 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts12-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3028

---
Regards,
Linux Bluetooth


--===============4796429699671664832==--
