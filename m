Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719976;
	b=UA78kR/k4EUtb70nI1gwgthLLrS706D+Zk/fVgNsJTAXc4m6zMyD3rzb8ib6eyY9FFj4
	 j+QDXHEL+QKpDmQxW5opetoq+Y890HxrhM/1VWuPGXO05+ULvMZ1PBorvDHWTKAfO2Im5
	 YxzD6LwBAfNGr/26eLfzHVtpzy7g6lj8FvFfytBEadVFylWHv3Rt/0EIPFAhxzN5o2BgY
	 K7FV7MxQmvtEIGT1RSOUbL7v7GT5w/5Baq9syK3uJT3ZNL9lXHj3LkgZIjUfiE/Dtjx3l
	 PRSoL7dFJP0wYxBMFdHKCjfpIYfUUtujBtLKPogC8IEo2xKRIsHnGyjs05OElapANUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=RW5bBI4QYAmcuNXphZaeO7CrDs0tSFwMvC7OAMt5Eig=;
	b=KJCmT7jSxUG6ExCwjGcTAFKugtzCDeOw4WjwArXH2v/2gX+eCw714loDT49PPsHYkuct
	 k3GxnyN10wAcBS8lwQlFCh+WFpn5okuMiITtfQZuAKaF2BbJ8j1gZWqNIs+9OKMaGR77z
	 sm3z+sXQ1C5DmajaBGxRA343yL6CWcw4pwfBHgInkzoi0/czsc5Jcl9Q87nx31ZegSAAS
	 BtLwslCL361frxGYeScgERWofI1wDaniK2BeUVDa5Shu2RNpdXSaRYHhW1CnXJ9Oej+ti
	 uads9EKeLQW4/SkpcPqAFNzVd6tslrybBN2S/Am4Vds0K3dkJwjROJj7/0d7v3aYWxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3VPHhwp;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9497C606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 12:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9497C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3VPHhwp
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5624bc0023fso29960741cf.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 04:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798719974; x=1799324774; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RW5bBI4QYAmcuNXphZaeO7CrDs0tSFwMvC7OAMt5Eig=;
        b=n3VPHhwpl0ER+QQHHcFJG5LbC5MBwFIi4+yYwLAxvKvPLKbaDFYi4BEP3MW33DbFKW
         LCw6UgwBddMQWOzPaMDc0Xb3BqOd2v9kQG+53tq8hLg2it5MMXygfAADBdSDHKS+wjF9
         awjI2cYsdIWmtSFJUSiA+j0tyyuu4pXWX0qdMizIwTmRzvJ5+9C4uu/yL2L7h6przAz6
         NsMdnGBGFjBVtYiHy8TIsh4ACpnQaEoSH7dyU75N0dDllSkPqnRgXqryrgcozeZYdj3v
         k5rNPXzEh524HA1B2SSMq9cq73HolrTv2vznljBcpN3r++fNLuCuFoQypO6Lx3zPmNRz
         bEjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719974; x=1799324774;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RW5bBI4QYAmcuNXphZaeO7CrDs0tSFwMvC7OAMt5Eig=;
        b=x7xbS9BSVI+LL1opiPu7XLAvkrWVU64A1Zb3lZGbeBaiZeApYgLi7nWXfzPxBBgWfG
         Mo5rvFsTUMycIXshlKAXDLcg7Rep01wVI0JU/wEtkTbF+NRmKDTcK/fTTIxg+nGKDxNQ
         4RJqWkVMSnNfDeIt30H1CDPVfh2WTPEtCQ+Y4M1m7VdfO4rR7L9Ec0IPwmwZUpavpqAZ
         QyDQfySAKqhmC3mg0BdtF6m1eH67x4MBlbIV0YqFjLbopizgE3NnUsugOXp1svn0DIKQ
         8YF9rQhcFLF7CyyecLtj1xMu98nWheNJ7VqdKuxJktVoELGRvduWsd/uFdFBySNJa6Gr
         i7Tw==
X-Gm-Message-State: AB4q+uGyuSMTwHDwxdR6F+h7JtjLcpsC9+KGkwCZOsHdKn0D9WinmU6M
	sKluFfFMVpuuLhNBG90RjyqSAEbFFjlJZHsCXd2qTSKV9StZXWNOIttnN8LFAg==
X-Gm-Gg: AZFdTZckkrAxgrfDUVDSxbK+0z7vdyST9KXtswFohlloGdnauG1BBfF+e7JSDe3nckG
	6x5jkacWp8T84qJn+ldvGJEQ8utUGnO6yAdWzuqjBJhS6Dn3NQehIP/ITdtd7xncjR4TS46kC/A
	Fh+kkx86km5YgE6Q8mX6gew/4Ff9zPBKfHGYNANAjDFLlFxl8GiGTWCu+BEItcCEzMTFq69+Nb7
	dd69IrDpIvQj3oPZbWF+oD4VaRzJ6jX93Vu+898MqLxf4B73FFGLei/e8b+AqdEzGZjagSLCUeb
	SAQChNeKBxToYxmvFYamK00WomSrWUagyt787fjpB+kmsyvBjGwknBrSiRw/dCjoFYnVpo5JRoK
	wIs6r+/i0LlQwqhORTJ5j6FFMD46afukkvTldyB9ym0fbvNyvoYnigus+X4eYeJ6VHCuPFFIPEy
	5YNQRXLHcFeWYNu30hQyI7xIi6Ihq+e6oIdQ9pZWYXTctgW2LvZrBGSrCNphvPiunS2UnEhdlRm
	FcQh8H9/Rj53BZmq2QOTN9SD0624ePTQQE4q/rczQrtt13i61HnQItdVqSghARDydbkLLuf2+dv
	g6DUBHh24Q==
X-Received: by 2002:ac8:5992:0:b0:560:465b:8a7e with SMTP id d75a77b69052e-5608f42f248mr474771351cf.5.1798719974354;
        Thu, 31 Dec 2026 04:26:14 -0800 (PST)
Received: from [172.17.0.2] ([172.206.39.213])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607e13a235sm261178121cf.17.2026.12.31.04.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:26:13 -0800 (PST)
Message-ID: <6b3649e5.cd9f137e.12e9a6.0fa3@mx.google.com>
Date: Thu, 31 Dec 2026 04:26:13 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4141527155369047076=="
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
Subject: RE: Bluetooth: hci_sync: Terminate BIGs at power off
In-Reply-To: <20261231101345.1921816-1-rolandschober1968@gmail.com>
References: <20261231101345.1921816-1-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4141527155369047076==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257769/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.69 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.31 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      24.94 seconds
CheckAllWarning               PASS      28.12 seconds
CheckSparse                   PASS      29.88 seconds
BuildKernel32                 PASS      24.52 seconds
CheckKernelLLVM               PASS      25.53 seconds
TestRunnerSetup               PASS      560.94 seconds
TestRunner_l2cap-tester       PASS      16.01 seconds
TestRunner_iso-tester         PASS      13.70 seconds
TestRunner_bnep-tester        PASS      3.24 seconds
TestRunner_mgmt-tester        PASS      85.25 seconds
TestRunner_rfcomm-tester      PASS      4.21 seconds
TestRunner_sco-tester         PASS      5.18 seconds
TestRunner_ioctl-tester       PASS      4.30 seconds
TestRunner_mesh-tester        PASS      4.19 seconds
TestRunner_smp-tester         PASS      4.02 seconds
TestRunner_userchan-tester    PASS      2.95 seconds
TestRunner_6lowpan-tester     PASS      4.09 seconds
IncrementalBuild              PASS      23.74 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: hci_sync: Terminate BIGs at power off
WARNING: Non-standard signature: Assisted-by:
#145: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#145: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 61 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15137868.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1484

---
Regards,
Linux Bluetooth


--===============4141527155369047076==--
