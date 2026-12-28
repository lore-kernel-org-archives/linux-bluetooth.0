Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450453;
	b=AbohEqKU6KO3oijxVRi7XrY745Li7o89IjYIFeLoPISdy205QvaGV5lbGe3NWfhLQmvq
	 Jva7qTsVX6dHgl6gi09y903HOjBlisvxVLLxK74SQqzcbul/MmazkpcAPjwJaKhcTexW0
	 yfFnzN4X4f9cSCsAoW+jq4jWQYoRTGZqSILOI4qokL3oAQDNt2REjm//g63yScbgVl+wT
	 VHYLok/cEvKPnwPP/6XbkcDDe9viUyRYSk6XhTD8/F0sPEtlqbM8mOQdpcdPYsCEi6Zth
	 mFQO8YxO+nJXJYQcWmrbl3dofbDfY58WwcY205SbIOkFKYz3OeNGZdgJ6rfGrtYHoPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=8EDhIiVykjljUh32TRKpz1CvyvDXoQ2ej8By/kuW7eY=;
	b=yqzGii5meXqMHE+GQLuRfBkMlmLJhlGKSQd1q15JuJEHjvAHVGPpmx4XXOVAi/09pC0E
	 8GhEFZYD+yqldMsa4ZjEr2gbBpxHAXQb0SQg2ji+msE6aNwjruYzbYdJGzjR9CZ8BteVw
	 9tlIE/uMcG9pZnJ13IRSNOBFAcwJ8DG+6RGO9l8N2j8Xl5vWG5H3HXMZ4BPrFraX93HJP
	 yRLEpewckp472xGsjJErq1Ldc2om4/n/WGn9FSiSCkrGVFY69w5R1KGV/6B/TGci1IVSp
	 eMrD9jHHhoshBBAgWs+QExydXsA70aCXQPQI5g9Uuw4CsQo8CkCp9HQCtwQ6pVK6KVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTTQzR7A;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5D2606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 09:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C5D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTTQzR7A
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866bd3192b2so1643103a34.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 01:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450452; x=1799055252; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8EDhIiVykjljUh32TRKpz1CvyvDXoQ2ej8By/kuW7eY=;
        b=KTTQzR7A/DeoHOXKpiKVDcGKEUIykovAen3ygQ/T+HzSClHvK06SG4iX/53G20MdZ3
         3cBZiDIyu8gnPrtqeFp2aEXoVFbhoFEh9aL5riQW4+wKqwi1NiwC50VIYH2e6h+P6g+0
         zpiSsH0DsRf6JagicHpMhuAV11o2RbALP/KU2BdtamIDirVyZqSjwVWYi5x1qDn5fnO6
         gx0YpD5FJJXFKCpfELtwoYHDV3YJS2rT2NWR1wiyXOo6ZoEXc4XTADM3uKZayl5TVtlJ
         O9Z/dfGr50Poxl9vnR2QfIgIl4rHVjjMakFXM9Jz+Ti6UWqTIwnB5Ber3AeqO81naSc3
         Zeow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450452; x=1799055252;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8EDhIiVykjljUh32TRKpz1CvyvDXoQ2ej8By/kuW7eY=;
        b=FTWR3I87AY6WoY4DBtUBfQ8FA5VpwnSKFLFLjEdfNTvhFe8c2NMhsoTNeKrfTFOEcj
         4n/2v5pANr70X7VOUxah2OJYYjKYl4L+8ckFfdZh6sqe+jet8ao6xAJ8GKh4a/tijyU4
         4akHLCPoj1zgTC19CPE48p5gHLuB/ZT5e3C7VjlQe3C9BwRrYSzuc15c5OzOKsGedOSd
         72VEy4nTchQDN9zQEIpvag0aFP6em4ZPcD7fwre7Ayy3qdBPOAHxAzfbdQv8492F2RWH
         agYnpI00YHnQ0cdLuTLHbAwgmDVvM9RVw+WLa4LQC+0SnYW3UbmpxPitHpJJuQYaaD/G
         k8Vw==
X-Gm-Message-State: AB4q+uFH7GQXKy2i4y11xU5vmfKdz7bLXFqyDPNVlrqmpkoJlR6tOqy/
	v7MKZcI71BiV+Juq+9Y7YcwnA5S739yIi0qhLbUIhl2J8HBzv5CSQlePSVymRc3V
X-Gm-Gg: AZFdTZd5Yo0sHF1NZc3ZuFFUl5PV6uUM5xzef2s10O+owNp379Gcu3NvrPE4mFjhNi7
	RfbkffFyyaw0Qcrl6WQC+QL8VGdapDgdyPROlRqJOmsw9KyX7fkJ3CkWa2hxr1NAIUDVzjR36fC
	PBkukkTFjQE4NJEUhDiZW6kzaMqRbADd0QpH09l8t8eYV7yy8TuuRYczKGrYsf76uPmB4spKLoe
	nccqZwS2+3w7Hjzc8qe8xhtl3d4hi4ud416U2nQFS8pN7irtemydqFFLA2G7/d980cHlSy8zYJC
	c8Y1ALTgOshZEnK4ic+yKosa+txxSvt6LobPa/wtqBU3LyL7VBbm8rUD0qRJSa+IhixrLO/3wQq
	IbuqEu5ALympsno34Kg7ixNCg2exYjK0hKrX5Q7+dePpINVHO8kbz9OrXJJ07BlYqwWjXrBlcph
	skAu6KdR5pywHYxIlG+/2MOVcOZ3BDaTfKdGIG0pUBEQHcaBDJzh1KgB4Blu3GZLvlpSk/vEMmV
	LtMtk39tqZvCyaTQ8CwKF34MZ+7qe2wGEDsUOZP8QMJl4CPqBdXq5ipQfmQM2d9jggrgGOCAI9u
	w1JQG+juSNs=
X-Received: by 2002:a05:6808:538d:b0:587:322c:e3ea with SMTP id 5614622812f47-5899d7b2028mr14355162b6e.13.1798450452126;
        Mon, 28 Dec 2026 01:34:12 -0800 (PST)
Received: from [172.17.0.2] ([172.134.242.194])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm19921349b6e.11.2026.12.28.01.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:34:11 -0800 (PST)
Message-ID: <6b322d13.af36d5cf.2ff892.ac40@mx.google.com>
Date: Mon, 28 Dec 2026 01:34:11 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2972288724306897176=="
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
To: linux-bluetooth@vger.kernel.org, rolandschober1968@gmail.com
Subject: RE: [v4] Bluetooth: hci_sync: Fix missing random address of set 0x00
In-Reply-To: <20261228081652.294075-1-rolandschober1968@gmail.com>
References: <20261228081652.294075-1-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2972288724306897176==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1255138/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.01 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       PASS      0.28 seconds
SubjectPrefix                 PASS      0.10 seconds
BuildKernel                   PASS      23.36 seconds
CheckAllWarning               PASS      26.37 seconds
CheckSparse                   WARNING   28.82 seconds
BuildKernel32                 PASS      23.79 seconds
CheckKernelLLVM               PASS      26.19 seconds
TestRunnerSetup               PASS      578.43 seconds
TestRunner_l2cap-tester       PASS      16.10 seconds
TestRunner_iso-tester         PASS      11.83 seconds
TestRunner_bnep-tester        PASS      2.93 seconds
TestRunner_mgmt-tester        PASS      85.23 seconds
TestRunner_rfcomm-tester      PASS      4.17 seconds
TestRunner_sco-tester         PASS      5.19 seconds
TestRunner_ioctl-tester       PASS      4.33 seconds
TestRunner_mesh-tester        PASS      4.18 seconds
TestRunner_smp-tester         PASS      4.05 seconds
TestRunner_userchan-tester    PASS      2.97 seconds
TestRunner_6lowpan-tester     PASS      4.13 seconds
IncrementalBuild              PASS      23.12 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v4] Bluetooth: hci_sync: Fix missing random address of set 0x00
WARNING: Non-standard signature: Assisted-by:
#144: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#144: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 135 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15129751.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1462

---
Regards,
Linux Bluetooth


--===============2972288724306897176==--
