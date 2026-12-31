Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675856;
	b=cTzLVdbTzhl0hlIJ/MvPE333ETBymH426SdS+w6iEu8WRX/jyc0GkFoXaMwR3gKjoHf0
	 csKXLXnzcMr7WFriiR2K+taOrv/hIyzMy7Z0z4VFerHxSjg87f5tYb5q7/HnDr4SXO+VS
	 0hDZlGdBbskOwGZW+AelxH7d/CnRy0RZzues1j8yZfRbWDsultjnHfS8IfdmpIcteHHgw
	 OvRKd9LkEI9tatfFz6Phfc0V2UHUGH+l0Ki9gqEf1kFth1I6m7jmgaMN41v1DkVD1fP8g
	 mRasmuVOZGjnTDLW9fdyjTpAII+YpCe1eumQ1pS3LwH8R1WE/fASG3AjqDXDeYTEXPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=qlEkwH1Vgp0FWkOn0Mb155Kiv02ibHLrRSpYQtJ6J+8=;
	b=lHFZcmkWWkS2638YL1wwjS6PduEHP+2s5zOmSyqlHwq6WEC+mvV+gGXKj3v2vMFwmyqE
	 MJFucANY3bV6UZas14aoxiPu2pJvjcUZ4ewoOYoXVjvvM5J4gKCX0/nKfTgwookEyHf7i
	 tVhr+n8usfXyDiePdUSH2fe7Q0+AZ2V4CNSfv9md+OVYSszp+xrduqr3qMugLwMPJPoDK
	 VVYgHcNiz3ll2BCwU7nQX3UF9b1oez2X61iNqH1YvGvDO898z4ILntNm4XA9mUJix6dfN
	 D5Oq5GoBOORaGjzvfhgEUlNRuj/KJJFtmZhmrUZ9SSGKpYCp1bQwAVgelpbd9bIB/fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Spb5kuvJ;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8C0606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 00:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Spb5kuvJ
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-96409406075so448280885a.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 16:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798675855; x=1799280655; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qlEkwH1Vgp0FWkOn0Mb155Kiv02ibHLrRSpYQtJ6J+8=;
        b=Spb5kuvJXHT8GiLCrqdCsdAMQVQbFzTztdMB7YJPk8TigWqfkdgs0nYctzFvD9sE5K
         HCms2IS69l4Q+6kw2uAA52yGZNJofNFCFZHSOioJlWfifiRyLtmQymlVIxwaqZRVAevE
         UUBCJhQnONeIynjFlUHAqvzxxq7IWlPiRIGj74ychGo27FgEnK3A5T1hFAgTQt93Ri0F
         9Kzj2OfLcPqbccX8MopUrcmvXvNRp+3E0ZNevjKnMFd2cn+TZ+AGU+UUK8KvkjdBKWpv
         NWBqqAN5xIBPxA5qeH5Q+xdYtl0YlK17Pw7ek9tTN8V+HQ+JdcRE4HaeE8ygbA4AmS/X
         Lo7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798675855; x=1799280655;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qlEkwH1Vgp0FWkOn0Mb155Kiv02ibHLrRSpYQtJ6J+8=;
        b=Yq0FgT6ctumlkhGNSKaQCPazcQWRFEjSeN+JmahDJ1d4vpOWwzVJ9GUq067Dv1N76v
         hrA9YLVxWBYbPn0juwybcaunL/0CXnAJgxrPpQFh5P8sFEop3+sxMWvlrQzSp856X/lG
         GwqT5TqFooENFYOa995FQh3TXES/FJWu9ZhJOpeeFbvfM/Trv94xzF1Xx0GzxdaC7eHk
         rZcK4J/DFnpuXrQXq0OkxVRtVFUJukeqi43w9wgqzcTPTyeQY4h9ewrdN7m1YahRf0qd
         cUmzZRYhPhnnDd6cQIB1XFfFcaZF2opCr3OmmSwzBy5uc4bR8HAlYOOheiazLqOxjtic
         8ESA==
X-Gm-Message-State: AB4q+uFNtVA0HtYWaZ2X+yz7BUumlIJMtNBkpIZJDGjI+C4NfgFWte3F
	u9D+hUxTzuovCU+iQDYFAD6+iKa0mVCZRVgUruUQX8Bg+6XUQIXEIg8uzDHJlw==
X-Gm-Gg: AZFdTZcdkePklFIGoyhoTDvazvGEQkZt3H9qKjDtVkiNHIdytkU5OWNdIZFByrWx4rL
	wzWzSisfAd3F9tC+9TbKl6TCeHAfL0G1IcMzZPWjDCwEPsC2xXV+Rp32m1o6prp0Ovl1trOqcbx
	zFSrIVrO/PlCGcT1fmeGCZcuvlFq5dTSOFqq2RVAOKBFh3Opm2olL0aKSk5VYLBVHV8e9Y8fhHq
	CY5tL+sl76OPezB7djLGgTY4ri5TkitN3ZN8Eplx0CQwJgCkUYbMZIf3Nv9wxHPi+H1fRxEemi0
	invL78EFHwSKWKBVjcThwCrF9NktOefiD8k4+JjiayeITI+QO1h9mgvMG/Cth92SWtHQf5JOU00
	AI0vj17pSfqa8GBukNCPFWcxFxKcABCK7zu1ILQBxfqPOh35KKevNfOIZybW3S16FRxYur5lVIN
	zqIDpjaog3HPEaAiuY0s2QvVCgPit0MWAX4SUjYHoF5nwf7QdGpIklRbkSV6PSvx6YiY83zxTZi
	UVsblxJ/VatVfc5HJZxax7OkKTJ7EhLDotYLWgRpHIWIFfA3diHlDyhoH+P598UP4OfEmIuuXU8
	57NTphF8
X-Received: by 2002:a05:620a:8f82:b0:956:35aa:e24e with SMTP id af79cd13be357-95635aae27bmr3357097685a.17.1798675855180;
        Wed, 30 Dec 2026 16:10:55 -0800 (PST)
Received: from [172.17.0.2] ([20.119.102.73])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9582b99f58dsm1662468885a.43.2026.12.30.16.10.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:10:54 -0800 (PST)
Message-ID: <6b359d8e.bef4992b.4d221.ab68@mx.google.com>
Date: Wed, 30 Dec 2026 16:10:54 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3247045090103397187=="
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
To: linux-bluetooth@vger.kernel.org, caffeinelobby@gmail.com
Subject: RE: Bluetooth: btusb: Don't ask an AR3012's second interface for its version
In-Reply-To: <6b359199.0aa58186.37a650.f65d@mx.google.com>
References: <6b359199.0aa58186.37a650.f65d@mx.google.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3247045090103397187==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257434/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.74 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      0.33 seconds
SubjectPrefix                 PASS      0.13 seconds
BuildKernel                   PASS      32.06 seconds
CheckAllWarning               PASS      36.16 seconds
CheckSparse                   PASS      38.51 seconds
BuildKernel32                 PASS      31.24 seconds
CheckKernelLLVM               PASS      33.69 seconds
TestRunnerSetup               PASS      762.48 seconds
IncrementalBuild              PASS      29.30 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: btusb: Don't ask an AR3012's second interface for its version
WARNING: Non-standard signature: Assisted-by:
#133: 
Assisted-by: Claude:claude-opus-5-6

ERROR: Unrecognized email address: 'Claude:claude-opus-5-6'
#133: 
Assisted-by: Claude:claude-opus-5-6

WARNING: From:/Signed-off-by: email name mismatch: 'From: Rio <caffeinelobby@gmail.com>' != 'Signed-off-by: Rio Abaco <caffeinelobby@gmail.com>'

total: 1 errors, 2 warnings, 15 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15137022.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: btusb: Don't ask an AR3012's second interface for its version

9: B3 Line contains hard tab characters (\t): "	Bluetooth: hci0: Failed to access otp area (-110)"


https://github.com/bluez/bluetooth-next/pull/1480

---
Regards,
Linux Bluetooth


--===============3247045090103397187==--
