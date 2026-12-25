Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231718;
	b=KuOJI01NcsnUXwJyNXGSIA0Qupi+tj4aPZAKy7JLhV3iluqPP2+bCChKWu6k/5jaatK9
	 kUdmHAGnDIOPhCwQJuRWrILhx+tTWIdbLUlnMhL4WXotbMo4VzxS7feFkTWaoMY/zgEID
	 NBZzCq1edFtzQdPKJ2HzekgwWgcIk69MHnfIFH/YeiA2DmGOiwFGi5ETx6PDk1uESxQ1L
	 Z0t+1/N9ygRH3gs9kcmjt0wLLVxszXMKvLtWvq38ZaTBtAdfPx++e/wL1JIpUna3/lDiJ
	 u4eSn6vbkEt9h6oh9+OT5hm0UghJ+sveBMD70SQ+r7dEV98P1hJxQkdOxctEGJksoDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=hDxyf9aSc6b+cwCRRbK82Accq9KEi8qAbJc+OPtWWqs=;
	b=keoV/+mYOJ/OGTsHOwXICKXNuKAvW4k49MgP+zYRDOS69NJ7EAa7NtyM2ZQ8mfR2EhfD
	 GOweBdh431iabq7BVrdj1v9pIyB4lBUQkSmJ/GzaHVRpNjorB7B9tfkqoicrU56IgE70l
	 OfET9VwPZ8Jgu/LDXd9F6uIf6nixn/W54B9qorOBoPM728qpvNY1jbvpnUpeoZuLL2426
	 NLFmCo92y9CPW6R7P0isql2dRT4lZ/5hW8vxCq69viiNgBO3TKsz22ykDheXW8Nw7oMml
	 +7CazuI/waO1nfFiqbqLmNUzfiainIHoTCL+eoY5VXMhoOykDmWRZNkRpxikA6doKUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS+Lnb6c;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012AD606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 20:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS+Lnb6c
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71dfc4d5104so2198152eaf.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 12:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798231717; x=1798836517; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hDxyf9aSc6b+cwCRRbK82Accq9KEi8qAbJc+OPtWWqs=;
        b=DS+Lnb6cA//Aub6PW+blm4ET1dnBVjKK3xwevgdmautRpHmMPNXETccYP38+ztDs0K
         4kWa9es9nBdBZxop4iPGfxHRwsnFdaa2OaZ+IAJKosiQMeP6Rcvqe2nu1vl4yDA2Z0MY
         zkCQ4NK2lKIhnKoBLv9hf9BAlkg4m2EqhoMkkqfx6BZs8qy6zzl5hUBaEKaMY/sQRUdY
         HPUtNxyk4Jg+VYb3LmY7bNgE5qYRBWiQXalVmelhHDgyUkTw08rUguhJbsjrVWBxvGlQ
         ooia9dWCrQvQ4Uf4bLoQwgwely05kFMOiNj36RQhOrc4IyBOzqte5p3eDLM0XoFfJ6g7
         aNxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798231717; x=1798836517;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hDxyf9aSc6b+cwCRRbK82Accq9KEi8qAbJc+OPtWWqs=;
        b=p53lmAmViZO11vreSGcqP8O3w7OAVqbSwStS1Qe1+01Fe0deWlx5+Utlk57ezULz34
         S9r33sE9DJc49L8S55NZcm2o6lKBioopjYplWjvkPpx14ZBYlH8oVlFedmjBN/VqS0fX
         OZOsO9cRj5aKqEw5zz02YDM9X8RLeXJY1yqK0G6T74MsIVphV0bNTwJb8/zPk0eUBjiv
         W6EaAFL6gaQ4yOzlaEzoWciypQpv3i7oljALicgdHiCNVBZR81UMwYI/2zXKK7j5btG6
         GTDS2Z2IBND5Marg5kXERvZ/de1mAionYVK4GR1Sm4Kiyt3Jc59TwmSKGAg6vnFN87U1
         xuhQ==
X-Gm-Message-State: AB4q+uFjBu9aQ0vM1uufKzIhKUgpoewPvV8jWpym1+XTbZoerypemTI3
	9DapNfj9JhYuPOgJdXsRqN0IUjKpnCM6r/0P6sn9juLj52rpq6xksMfmBy0C/g==
X-Gm-Gg: AZFdTZdap2FGitZont63bymMAFz88Paa59dXMi/XawKyBrmkCULoxGJIIShT9iD6Py/
	RKFpfF+TbQyaelm8FikeYz9nxozf/pJVtGYlGtMH662TQIFO5PI1mxOV7ayZKax15iDC1iUZtVu
	Mi0P/2z0oR7DZpSRf0NQ/4KsYT9j8oN6m+5v0cGQjnppSKxzcqZ/YzwlkEFYc+za2H+kU6/4KXV
	vsmEyprnbaARa9wp1bfU3yybvkX3vMXj7I/IwfXLiRA0X/kIS4XJWN0vnQ9bu8CbNbiErklkRRO
	XXZJ3SgOCblSyagLCrV7fNvli7hgrPhoBqLO8Wrxz+Ing09a/IZRgpBKGr+55aC4EqNisArT+PX
	Ch/3suulZiX0uKVM1dmf8Snf0pIXZs3OuC4T661GrizwXWmAC2tR7oN5ekugfHhHlMabLCU0een
	jjhInkWt09vDxMc07XMJQEoK9aG6Yf5yrWQr1PNZzKy7OZ/RgIay63n472Xlkf/fUUWeIfTJxQq
	QMwdfWJv+ybUpEVp3rUidshiOVchc3WPXPd2vJnz6V3LkyMeG9PATR584DoRdOfmCiJofVzNgXL
	X0YBWg9yUs+jdSAxbEUaQIwW8J4hog==
X-Received: by 2002:a05:6820:2905:b0:6b6:93d6:afcd with SMTP id 006d021491bc7-73ac49a28f7mr8985677eaf.26.1798231716848;
        Fri, 25 Dec 2026 12:48:36 -0800 (PST)
Received: from [172.17.0.2] ([52.183.219.66])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73248da9b32sm13371441eaf.9.2026.12.25.12.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:48:36 -0800 (PST)
Message-ID: <6b2ed6a4.a994da48.b090a.4918@mx.google.com>
Date: Fri, 25 Dec 2026 12:48:36 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6041432606735549545=="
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
To: linux-bluetooth@vger.kernel.org, junlin.zhang@oss.qualcomm.com
Subject: RE: Add QCA6595 Bluetooth support
In-Reply-To: <20261225-qca6595-bt-support-v6-1-873611105267@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v6-1-873611105267@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6041432606735549545==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1253831/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.36 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.56 seconds
SubjectPrefix                 PASS      0.19 seconds
BuildKernel                   PASS      17.62 seconds
CheckAllWarning               PASS      20.15 seconds
CheckSparse                   PASS      21.89 seconds
BuildKernel32                 PASS      18.05 seconds
CheckKernelLLVM               PASS      18.22 seconds
TestRunnerSetup               PASS      404.27 seconds
IncrementalBuild              PASS      18.91 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v6,1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#209: 
new file mode 100644

total: 0 errors, 1 warnings, 41 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15126201.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1448

---
Regards,
Linux Bluetooth


--===============6041432606735549545==--
