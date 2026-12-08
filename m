Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765488;
	b=YvpraL59xyIo9fumF+bg6DkCnNRWipLNJOWl04AFY3iu02t795PGME6z4s5PH3b74b8C
	 uX4Dl/XG8RUFEYzBmeGokzx7GZo832xFn2PMdCayL/J235y82S1hiua1gRzU23nmcBTL4
	 PTZJzASW6x4B+x1SBQ3XTOtOd504WUSxCqbsO+l0npmugn6UguTHrhEHM2+SgdcODoul5
	 mSH5I6Gv6XrJp7CqvPl+zX3LOMgaqntF3j0l5fmHWLqIUHhYrUhAuaJB8EPeoEAEw9lKg
	 7z+g5ThzjfymbqjmZB3qYdUifUaRGZ1xtD6Ua5Ie7tS1WG5ZG2DrH7mtrH+yy1hKT0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=qxPK+I6GoK0IiubuUzLFJGGDVJvTrssrF8GLYhkiPV0=;
	b=k8VLD8fm7M43iwrl3DjPU6GPYe5phneK+ffobJOK6ZB9nnhfLe2SuJJHiXuJiASk6yQ9
	 pYICqxXtuJ+Lw1CE/o8Raz3BVGGJFNY7nk6lCcjsZGhP0HuiViIyHgoHtbUmslrtyzt3q
	 Od858YTSq7HMr+XmLpvYLrdEuEtu1qJ+4slU+9zan+hxAoZYZNrJS/BMJQ+9CK82+gHj2
	 TEQpBghY7YD+fDUNUX+QLdiKJ+seWSzBuzQfTsW9Qn1kUm9A199xQltmKVR7Wbch666FJ
	 jJb+4AEmr8lcHE+m0aKu/HfML/adFYcgqABQP6/hD7EIsGs2spSrv/m2q9WQcjhjlcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ho8J35w1;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD0E606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 21:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ho8J35w1
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b439e37813so160130a91.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 13:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796765487; x=1797370287; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qxPK+I6GoK0IiubuUzLFJGGDVJvTrssrF8GLYhkiPV0=;
        b=ho8J35w1+a1RLbKKQpB2hEKaqHtbptNZRiC8lUsj0/s0yEbEw2gMKEnAgpOpWeKgtB
         A+KiuSAgo0whAaWGyR2koZasjnKBGKw+R/v+Uz4dHHhXH2RoC2ho2eC14gZpoGwJ0W2+
         azlKskxYqxwFWfUmQIHZduuQlbcQ+Rq6+yEGR7BNpMWQX4QizbV7fYxuOMYDYsV0/wPB
         roPX7PYQyCmeoVBsg9tQZdofhCbCABmu3DeLagUHuy3OiKTjRxfxvi8O/b48TlIMzB+V
         pmtlxPxkRz3sVdJVaRoY1Xk5IAWceN7xQiCJqs+cl/R9VclB55tTm0uwtNBIzHHd+qM0
         DMYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765487; x=1797370287;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qxPK+I6GoK0IiubuUzLFJGGDVJvTrssrF8GLYhkiPV0=;
        b=LPqwVnyIvyzi5pIkendnea+sHhFctuyjQJ0bIC+YJsH0olQCLHdHXFMlMNxg91646+
         UsJO3GSJxSTJRroDJwx/+nFWLxe0BOV0w5tHFH9i/LKQgxNEzbjznJmnYN5n0g1kaV3b
         2kfwHH7DElWY3Cb9ATM7jp6IX2sun2YUBGbCISvMduj0TqsedhmOjpz2EC5m22pIYRu5
         JJuSu420r5qqXjAONBnne4TbU2Dh3iopCZ8cWCvyav5RAzrSVpd8LltYrAFMSu6spve/
         q11n6gYj77qQBWKkSKi85PItaBp++z1u2ULkl8xDNZ/kuSEGzz6iNAQgnPaTtCuqlqZn
         Vw0w==
X-Gm-Message-State: AB4q+uFn98hIzHTHWtgnR073EE/8jd5epkXqgAsy5VCXn31uF67fyFu3
	qGkbW7mZ0RyE7OXcAS3CcY/+5A4riUg/F73dNNApnTluGeIIIk8Ar04eb6ejVw==
X-Gm-Gg: AZFdTZfjV3nZa93lMmGRggBWySBXM968g48xqHPjLqfiVCAp1VLd8yxQnP1KaXb0P58
	hg1fmzvIxlN3VEjPpK8EKTFLQsPcZHEqQSmrov6n/eZua0YpaJW1DxkBqWWTTdxOO/qJDQgaKK3
	sacL4IB8VwS0/X1pE+6Kvri5tNQ8/pjzDcnzaqi/sSCMaGNV1DI58WgKPtLaITzfqZEY4vUGjg8
	YPt1HPG+KNw8jLY87IbAPIuGO13AGU6UmO5mhC4sYuBTD5qpUAYQl7sqXPJ9Ks5+yNbBs6MS01b
	0G16MbI34sMnJjVVeDpMqSh0XGJc/EWfrQH/4B2KUtF4Zx4pFXmVbiApzgGLXkXXA9smVBHT+j0
	BTH4UlQaRPYvi+wqTIMrRSwK4hTQodl7ZxjfilsARK2P0bHtfLhkkPHzaLSVW/fdmhb/vtGlc11
	+gGZRs6Y3DcBvTcSnPS+a8rpKF5vbzvKWem6Nb796rHaxklNjRxLUWpDGhCfUjIGg7q0Y5u3TNP
	UlbDF5uh47fCpJAYLozRjeangLtHQMUGU4vKnUbjGAzwM/dBrCtGfdJrNfAvUjDWrIdxFZWNqSU
	tkqqt6+f
X-Received: by 2002:a17:90b:3c88:b0:3b5:a01a:2bde with SMTP id 98e67ed59e1d1-3b86f596fe0mr682042a91.20.1796765487088;
        Tue, 08 Dec 2026 13:31:27 -0800 (PST)
Received: from [172.17.0.2] ([20.120.158.53])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d1f67sm417182b3a.18.2026.12.08.13.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:31:26 -0800 (PST)
Message-ID: <6b18772e.1b1bd6c3.28e351.d9fd@mx.google.com>
Date: Tue, 08 Dec 2026 13:31:26 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6543442036275840919=="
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
To: linux-bluetooth@vger.kernel.org, akolesnik@astralinux.ru
Subject: RE: [BlueZ] gobex: Fix utf16 leak in g_obex_header_encode
In-Reply-To: <20261208115106.203187-1-akolesnik@astralinux.ru>
References: <20261208115106.203187-1-akolesnik@astralinux.ru>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6543442036275840919==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235592/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.25 seconds
GitLint                       PASS      0.19 seconds
BuildEll                      PASS      17.59 seconds
BluezMake                     PASS      251.74 seconds
MakeCheck                     PASS      2.03 seconds
MakeDistcheck                 PASS      131.28 seconds
CheckValgrind                 PASS      127.09 seconds
CheckSmatch                   PASS      248.21 seconds
bluezmakeextell               PASS      80.78 seconds
TestFunctional                PASS      982.54 seconds
IncrementalBuild              PASS      242.00 seconds
ScanBuild                     PASS      912.27 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[BlueZ] gobex: Fix utf16 leak in g_obex_header_encode
ERROR:TRAILING_WHITESPACE: trailing whitespace
#130: FILE: gobex/gobex-header.c:124:
+^I^I$

ERROR:TRAILING_WHITESPACE: trailing whitespace
#135: FILE: gobex/gobex-header.c:129:
+^I$

/home/runner/work/bluez/bluez/src/patch/15066455.patch total: 2 errors, 0 warnings, 13 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

NOTE: Whitespace errors detected.
      You may wish to use scripts/cleanpatch or scripts/cleanfile

/home/runner/work/bluez/bluez/src/patch/15066455.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluez/pull/2995

---
Regards,
Linux Bluetooth


--===============6543442036275840919==--
