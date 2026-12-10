Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936567;
	b=uHjgO60l2TeBjXVTEcaO6ACgQ6SXxXK6c3HsMsvWQCg9kRoo/D0wue3W2Fr574s1Wj+5
	 RB2c/+5tBj24/kKyDGDBxou7rzFchqpdq2zwRxoacCP+UJHcvBpCXGWBeh+diDAdk+oxu
	 6CcRnYFmfge6kkqXMqvCeJvEYxU5vX1RT6xEfESFFPN/5IqBGQFZPkUxdy72bvmo1ePnQ
	 cKbLzz/zfZt5+9x0kB7CXqDu154A0ubey+HSvEEMCOGAMuy5enMqanNj7MmyKw9j7XkBm
	 C7/oYzqiCX+vycY1TyS2S01l9NrFfzZ2K/SH5kcLha5dfvXr/LLXn2x3HEWk/+y6X0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=XOAwjMcDyvuY3k786vMNYqv02Icnf2gZoEKERWA9xtQ=;
	b=IBypeVjM0kiEwHjHU2iAevGRIQlMI32Tzn3GdWCE80+n7J+gRwJrJpFpqN3VcGf/Bzzf
	 auJdo0ylGfZyj3KLZmDgvK3bGvWdMOLa+rY3OUmB3nkXYAYVo6IuKdamneoQNPNabLPcg
	 OUC3MKMA502LfhUw3ugl7Fp0Wt8BtdeclGMcyRaDsmI9s19fBGn+tYbiHasDxsyTGn1ti
	 VMJaIrN9SWkzDuo1XijXVRBLgt7gz8oxILbpeWPK1NyrLH+DpRdiBUwAdQwXmcT0+OWEq
	 pvjO8ZdB5s4nI/n5PmjH8FRnRhEfSRuulENxkLHID7Q4ChJBKha3NBDGVt6MIdegaMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hu9cRUrb;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C53606A325
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C53606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hu9cRUrb
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9214032a2fdso2250736d6.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:02:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936565; x=1797541365; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XOAwjMcDyvuY3k786vMNYqv02Icnf2gZoEKERWA9xtQ=;
        b=hu9cRUrb+X5BI3YFqjZ1dv1Vup3MUubAd3qhkUrBOpazv3nHiUfV1L0jI+JSnOoAHl
         PHHvBAWCVsf4qZSRMRaFFngtbquERqHFP9M4hMFuKFaB7pg8jkaXzLLgHzPOdt/G7VUX
         5lQq8WsK0jn989rg4LGyccGYUFCbywA7/SkWsUBCWpRVQAP4FD0RQzACcJdiGMp0V3Eu
         JLHCVnKftzIhBohiRYIh+YQ7PCGfEBmb2Ufprd4vF1gpGqebyCnrS4/5fZCcb1D9itYu
         +kYY9rBHkNCekBfJyUpXlwMnk/66F1tZ6KsNU1evKlw2IOqZPlqigpaYCn1Gipr9/kxD
         Z/Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936565; x=1797541365;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XOAwjMcDyvuY3k786vMNYqv02Icnf2gZoEKERWA9xtQ=;
        b=q5Y06/Yij5m58LJsqwLp39Im4h6BPW9+gePxgxdR1Co2rtxhBy3ZQ5Mh6AQ1nGeBj7
         0IhjsGoMcoQLYfSoh50x1frW9FnQAeGHWYKqpCK1MdgIdVnhKPIcVWbncc8Ym5L3vI8r
         zoFoKOaCkKvCXdKDz/gbUoT7sEqNhmWXY4aUVQ42tFJAr7QZFavYBzCRyctb7ItviBIM
         5azTaiNESAtGC5oHbY8bAhIJcKcLZ+iDHFODuYGZ0/u3d6Y/S2WxXMzSE4eWMwnsdVS+
         2bc/2fQg8kkzac+PULArgSFB1xdK2+rvpaNU/IXqp/soSVEjmxG4OVlUA1nUAqxBhDsR
         KwVA==
X-Gm-Message-State: AB4q+uEOJhc7WCIkFYONCqFVlVRHbf1b3lmpfXLOgATRgyabbN3ocrmf
	Y3zrIkG4nPoLC3QyksR+UsK5YZS3D4UfMwuWdzI5JuWsJblJnoCQxb+gJxhDkQ==
X-Gm-Gg: AZFdTZdCeYSMmk3lIlXd2pZDA2LyKHIBXkgRqzZDqwX3T2XRsCWo44qgeneVDKpxS4l
	yQJFxJkDZzxtuBKENuJcVnctKuT3N+ZnzF7FqfsAcLZTedOqMo4DacAoRIwKxac024mcug+VLlY
	mfnjtUIymcMrr848DebIf4L++Azh/Demeh2vnO52HzXHmLtBN9YoYdeaqDrbDfoORcJZu6olxmX
	EFz3EWVA8O69u82PpzpH12FX4baneSF5obYWO9PfnqsC0c6LjFN96pA4UDCJMyfEvC89ib+I0CD
	vK4NnCwHrAbsjEVEw+nqrv8PaJh80rAQSnoG/ZD4gfdlw/OaJquVrN9U9nAXwCZSX1n7xJA6RaP
	DfjvsMM4G7zL+O8XMfRK8eWH13lp5Sbx19J+oc/R4DJRPEktYdgbPTq6pyhiqCbBM1wTvo8AEBO
	mXKtLaNDe6Kd6NUmb/MFhSqTcombkS7lvsp41uRQ7YAqLuAaRmc+p5z3j9hLIsqITTBEeZ2qPeA
	NY0akDleCxRtXhfA99eOKrK/LAZsZXTuHLJrsRrNY9lN2t6pZMGkeW1u6wnWqQX
X-Received: by 2002:a05:6214:76f:b0:923:d1d3:225b with SMTP id 6a1803df08f44-923e492cfecmr5609786d6.5.1796936565520;
        Thu, 10 Dec 2026 13:02:45 -0800 (PST)
Received: from [172.17.0.2] ([135.232.118.52])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3eca14csm4062336d6.27.2026.12.10.13.02.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:02:45 -0800 (PST)
Message-ID: <6b1b1375.4f846d36.27d8c.625a@mx.google.com>
Date: Thu, 10 Dec 2026 13:02:45 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1235947552309943261=="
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
To: linux-bluetooth@vger.kernel.org, simongomezarango123@gmail.com
Subject: RE: Bluetooth: btusb: Set HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for Intel 3168
In-Reply-To: <20261210164906.11827-1-simongomezarango123@gmail.com>
References: <20261210164906.11827-1-simongomezarango123@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1235947552309943261==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238856/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.69 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      0.31 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      23.87 seconds
CheckAllWarning               PASS      28.14 seconds
CheckSparse                   PASS      29.23 seconds
BuildKernel32                 PASS      23.98 seconds
CheckKernelLLVM               PASS      24.71 seconds
TestRunnerSetup               PASS      560.23 seconds
IncrementalBuild              PASS      23.29 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: btusb: Set HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for Intel 3168
ERROR: Please use git commit description style 'commit <12+ chars of sha1> ("<title line>")' - ie: 'commit 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")'
#145: 
mSBC. The transport unit sizes are already 0 here, so commit

total: 1 errors, 0 warnings, 26 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15076326.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: btusb: Set HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for Intel 3168

53: B1 Line exceeds max length (81>80): "    Testing note: the identical quirk was tested as an out-of-tree btusb build on"


https://github.com/bluez/bluetooth-next/pull/1337

---
Regards,
Linux Bluetooth


--===============1235947552309943261==--
