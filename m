Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749574;
	b=C/hXvGynkWFeSFxsog5VPPOJ2aUJH37neysRovEmwek6NlaRMT2R0+ItbKzinbNVunZ2
	 pd43upjSv/H5TDmP+Ov1gh0IqsAMD2iZ9UwdrQqllZx1zJWqxIQndcIgov/PzMPOS5Ssr
	 ZAiz4YlsMUx9Kb7GXXmC52nhdRzfrrMGYCbBCSfnLq/aU7nZ3lMtrKjz7h8QtubajfeIG
	 EpLwFPq1VlzLNK2sV9u6c/niKQ3Lb2CZgaezQav5n8zPNZJAMsHP8rfq3FC6wig29qKJe
	 dclVlkEHoOazTGtMnvoRDmGPJe2SGfR3OmwxxXC1zNpU/IbClA3RpAvDpmerkEhMP2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Vw2AXlig0V9WmW4kZjWZYWZ3kctNnxB1/5qUr1BNaNg=;
	b=YBC9b40KFxNN0dE5FmUewlC3HiCl5Nf2DPg1BlRvB/3SNwCCWe04BuTkFJurRGFkwjK0
	 EXzrxJ5nmROomG7YxFzJYc3mHilsQDiwidgjf+HBUr4u9g0nk0jSQM0irbPCvhjSLbfpO
	 IGwlbtmk1S1XVasoPzBEGy3ip2vlbESVewej9wgKhTiqEU0ZFEQb+cytSyJuNxo1bZh8X
	 l4BsOqIBsDyK27MDgU9xp7E5gnKAadv5KtXniRnlG2AN735RuW0elIQdqgHY1kKlKfENU
	 OH5+7kpS/KWUdBR5ZDDXnNvMgpM2xdABHoMXbsa/UtOL2FkF63J60vS0FwM3cxtP6uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDj9iyeU;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E37F606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 17:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E37F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDj9iyeU
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921e49d62d4so385956d6.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 09:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749573; x=1797354373; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vw2AXlig0V9WmW4kZjWZYWZ3kctNnxB1/5qUr1BNaNg=;
        b=wDj9iyeUMf/k6v3aJj0pHz0bFPjFFk1iN8G/akKwUEUE1LcfNVOaZf+ez+9Ll1Im0z
         ld5wnl4QvmdDC73tRHURXGCbo8Mr6TAQjTcOI3tu6hEN7+Unj4e31rXd0FrzWVUhFEBQ
         aPNgB5est6Q8heLrJ+hMhDTZ5tU6rctwTIbuM7EKQeO81sYD8Egu0WxmaUEwWsg9Pvx8
         7sDkYSVObRd3hCqlvDjBZmeVFqSKjimghiIlqx6QhU+cFh5Gr9ziYEoK1DVso0ow4Awf
         FVYmn2deaCnoeUY5QgdpjzLeMTPbdFu1RbO9fjTO30FN3pI+AnaXCfQVuHpD+12lCdXe
         0xrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749573; x=1797354373;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Vw2AXlig0V9WmW4kZjWZYWZ3kctNnxB1/5qUr1BNaNg=;
        b=sNf9HJ9/FOTqI53VR7yS1aOPTFbVzbTvYw/8YeJqd9v0lf8GW4jiDPOgLUjj2sSSFU
         MhuLwWAoBAEvoO+cY0HW56Wv23PatUhXpg0bG6GbJelzUZgbouIme8LYj396sFBDSHqd
         R9qsrTlDRs5YdV5DVRm0k0q1CczQYTvWhyP61K7N7chw/B1rVvM7ttMQrzFGODgcl9bK
         C1cX4w/qQvpwiTKYmki0lG3BmU6cGDFM0wGVyH6Q5jtdZuO9MjGtNUzDU94zTYmD+wBs
         cKIX4FDPUcGJv0FLrdQuTuBKl+lj5I2KlBMUQcaJfdWzax2nfKGzTBAP3f9L8h7YzRt4
         FEbQ==
X-Gm-Message-State: AB4q+uHwWCnyjsf+hcoCHfTi6OJcPtlGGbeVtMJ8YRPVKCBJXR0UQ7xO
	w/giBAInZCGSLsEXaWC0P2BJbcQhwClSBc18/ME4l4Qna7ifDs+PsQJsqcTC3g==
X-Gm-Gg: AZFdTZdgdc5rDAQbaVkVz5VgqUVlBrkBRIGDKSN2nysoL/ZyXXoy+ygUwVR+kXTvLL1
	MHEI5wXu7uneI/xrH5VY6Ebz8Hl4xrpgry2YfrnUoO7nZB+rQ2s/51dSZA3LmRzaqGGr1WPsc+s
	oNI3mEmkweFDtBKe2XyabEOI3jJJRKnumHz8A0l7EdLrmZ2XOz/gieBIiAWdd3fapOVs4IPpt3I
	IAIjc6DGrO3Uj1dvd7266vxQi3k90DxtlqITQwtXrgj0+z4Rm+09lh3JyTEcHp2Ge0YzCrgfy/E
	yO8I6JP7srT91i5U3C9wUEqx5pNOsJc6mnJifgEcGk/dJVq4e60r22/apG8NkpPrsQFNU7k0zl1
	3YfP3PvXHMSjmyipRzOYWmgfAZRqI5wp1ilEoC6gvmr0fA7EI3/tzhm9dc9lZ5LVxTsjiRGEn2R
	pJ8nDi1dXMZfD3g/2xr4bVqyidJ7hNGw175q+01Gv5WbHTasjhwhoC4WLK3Hw2SXfC9CnVOOmKG
	R9bQxUQuAlbBB7mpjIP58Eeym4U3BgMqclH42AbfJHzH5zJKhQfWvp4ICWk60k=
X-Received: by 2002:a05:6214:2621:b0:921:d4bc:944b with SMTP id 6a1803df08f44-921e247ca2fmr194466536d6.43.1796749572976;
        Tue, 08 Dec 2026 09:06:12 -0800 (PST)
Received: from [172.17.0.2] ([20.55.118.112])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a4e1fsm116633096d6.36.2026.12.08.09.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:06:12 -0800 (PST)
Message-ID: <6b183904.bfa97ba2.16a370.2e16@mx.google.com>
Date: Tue, 08 Dec 2026 09:06:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1659646002447861779=="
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
To: linux-bluetooth@vger.kernel.org, viennaoffh@gmail.com
Subject: RE: Bluetooth: RFCOMM: release session socket outside lock
In-Reply-To: <179672844189.23200.4751312134696814796@gmail.com>
References: <179672844189.23200.4751312134696814796@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1659646002447861779==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235547/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.75 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      0.34 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      31.38 seconds
CheckAllWarning               PASS      35.15 seconds
CheckSparse                   PASS      37.32 seconds
BuildKernel32                 PASS      31.07 seconds
CheckKernelLLVM               FAIL      33.82 seconds
TestRunnerSetup               PASS      751.93 seconds
TestRunner_rfcomm-tester      PASS      5.56 seconds
IncrementalBuild              PASS      28.80 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: RFCOMM: release session socket outside lock
WARNING: The commit message has 'syzkaller', perhaps it also needs a 'Fixes:' tag?

total: 0 errors, 1 warnings, 0 checks, 9 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15066359.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: RFCOMM: release session socket outside lock

39: B3 Line contains hard tab characters (\t): " 		module_put(THIS_MODULE);"
##############################
Test: CheckKernelLLVM - FAIL
Desc: Build kernel with LLVM + context analysis
Output:

net/bluetooth/rfcomm/core.c:782:2: error: releasing mutex 'rfcomm_mutex' that was not held [-Werror,-Wthread-safety-analysis]
  782 |         rfcomm_unlock();
      |         ^
net/bluetooth/rfcomm/core.c:47:25: note: expanded from macro 'rfcomm_unlock'
   47 | #define rfcomm_unlock() mutex_unlock(&rfcomm_mutex)
      |                         ^
net/bluetooth/rfcomm/core.c:791:1: error: mutex 'rfcomm_mutex' is still held at the end of function [-Werror,-Wthread-safety-analysis]
  791 | }
      | ^
net/bluetooth/rfcomm/core.c:784:2: note: mutex acquired here
  784 |         rfcomm_lock();
      |         ^
net/bluetooth/rfcomm/core.c:46:23: note: expanded from macro 'rfcomm_lock'
   46 | #define rfcomm_lock()   mutex_lock(&rfcomm_mutex)
      |                         ^
2 errors generated.
make[5]: *** [scripts/Makefile.build:290: net/bluetooth/rfcomm/core.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [scripts/Makefile.build:572: net/bluetooth/rfcomm] Error 2
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [scripts/Makefile.build:572: net/bluetooth] Error 2
make[2]: *** [scripts/Makefile.build:572: net] Error 2
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/home/runner/work/bluetooth-next/bluetooth-next/src/src/Makefile:2243: .] Error 2
make: *** [Makefile:248: __sub-make] Error 2


https://github.com/bluez/bluetooth-next/pull/1315

---
Regards,
Linux Bluetooth


--===============1659646002447861779==--
