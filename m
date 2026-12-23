Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997609;
	b=ekP2ho8Vkltzsb+OUBlUvaX+kg0JBlusdg9OysNaanpUSspLBDpqxUiKFx2pt+guJICT
	 CKNjOOQQwCkPDjxd0QY6jTNPdDLzzk63poAfU1ZiIsmjuqK5LPH03nvmmbVGBdyIT2S9q
	 54ELDOTXU+gzg6PcqbXK2yf7eLc68IJAJ8HxgFHADwUnw2hvLcuda8N53uDOVoI9LalJC
	 CwAsAD8y7sddWF85SdLN/JbxSKPRutSqgTBLvkgbyBs6lIj87duAE2TP+shz82FykQ27B
	 Ud/c1qghnU/uh6zFWcuo0c3YI5Qc3Bdsrj27F74IrTKURqUuxRdbKg3CJmr88RP4rzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=74p9f5KW7MaLzO0rHgSpfXg+FepQFHYKZNtCvhTN/YQ=;
	b=3vBU4cUDBIbvdkeoHjbMw+NynrMf+5DsIsUMovWI9laJY4VgDDBpTD5bqYZzVTubtT+7
	 u4+duE1ytLH3vWpqLmojg52fbIFGbk5PK3OPEllZKQMxckggkf+ttRnesCm4NpRHMNsZO
	 kTJ5xQYMTMCUMEdeb9W4YWEbVJ/RSbRI4DgKP9phywC3zz0kyfd6HRAl8/hXpCo8VDE1M
	 WFruh1cd5xjlyh2nlqioNjRCYSH6DmwEE50NvckcWPkSpt8VQLiEEWMv+86HBuGDG9rUL
	 zjim4cJodeizQkSlmx1KNyUmJpj+2Ayg3+KKmwDUDSutNziuqJwEUSZIuhVuhTLb99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bueAqxrn;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CFC606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 03:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bueAqxrn
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-6e560e00a86so813435eaf.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 19:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797997608; x=1798602408; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=74p9f5KW7MaLzO0rHgSpfXg+FepQFHYKZNtCvhTN/YQ=;
        b=bueAqxrnmzuxzd38IChgbDFH6WQRT4tp+R+eZJZRw4M1FJlik28LOZjZn2Ag8pobyw
         77Gb45fm07zmq57TGc9mdPuPYciWK2ANkjDmCdqqaPcisZidVWcHBQMCZ6iaT/ElIXVN
         ED3usW+XTRUaKFc6ZOrftGi+HXSm3Xv+O9Cq7SemB69zq2gqMrr4Lnevr1eX4WLGjgrC
         kBR4Zk46uISyEVu3P9VqdTa7T7Xj0GzsOdb2umzYxfZtu45Qh6auYiRMUS4LW2/jU+yL
         TiSkCoewAaP1l16c5e2feTTvTfhS3utRNieSmiQGN6dC4UBYKqCLjh+Jo+8wnkE5Z1uE
         LjXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997608; x=1798602408;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=74p9f5KW7MaLzO0rHgSpfXg+FepQFHYKZNtCvhTN/YQ=;
        b=QkaiCg/75Me//Cp6q8Ff6lDX2d6mkHaQV7KBA7HEQhOovmjL5CZxZaLcdTr3MNJM/R
         hRzlRkOeNqrAXuqhvfEyAAXB9yyCIKQxxqYdaf4tFEDOxp8hZSEvchKyNcfv1lu+qxcO
         5j+YvJVBm0PeTBgOuWROHJQ66cnlXFixd0nS5zsIg/qzZ3aVUQMUvhkAzbSX4tNUbhUY
         0nKKuaB1C9cteUNEtWgA/kX2Lt/L29J3+ZX3SoynqgydS5Yp/xsjGfeq3f2qOkuxF4/E
         Lk1+HuWr2ayXyi2OZb+gRYzVcfMt52jk9T7WKxaUpAbWSDgQ6eqRFjPsC8RnYxoZ2s/Q
         qp4g==
X-Gm-Message-State: AB4q+uGFyAO6YB7SAEweKed1iQ/xevwtPscpugqhV49/HNNC0RZBNd6K
	OS6DZqVmhAb7WJyic9jsibWUiwb3ceVcYnXSsauAJ5RQgbUzLNBkPuTqCfYUvA==
X-Gm-Gg: AZFdTZcvmFHpagESmfhxJHBG3DOcGN3wXkHDH8zvSkmyEN3cZIM5TOh1RMuSCbpUfqF
	7y2L/sDt4rz16/6VtjM/B0W06EzgDFmSy97dLHDMCi8uGLyc8QJv9ZAKUXqLVG7MKlEWRzDa+tP
	C3jXUIrSEFCksfJIHDwuU37CIT/AbrMJsztuP45Mx/NRbZSK9oWBLSYLltvEnXUfgN05af7fHa8
	zA1A9rx/xc5+CNovU5ukjIGCTmEsunDQWubH03E7M44nGzZG/XYNhXYFdZF6duJw73DjPRAw+AG
	H8R/I5/FTWP9qde1CbVeYRb5rQ8XcQUKrdxQ+AYKk6tVgOqOhf13oLrK3iScDYtKGymKCGQyFtA
	yfaNjhUjyDMv/2qfRpL3MUgha5eYsnNmBrlOGYoOe1It0HefiWTtx9jsDOcH9ELSnm634Ow6fbm
	x81vSywMl5Akz3H/hOrBTvTt31lB+PqORbJv5vC/nQicvXIfOeUxItGimHomFlYbUKSl9pUXEQ6
	8jCcEUa9B5I8gQw1zw1FbQvZ1w/hO61URKIYGV9hRRQDuDmx9ywcl0TR94C8IkgWHy2uKVooKYL
	hkALE7JiLw==
X-Received: by 2002:a05:6820:a782:20b0:700:52ae:7e48 with SMTP id 006d021491bc7-73ac667ac50mr2444260eaf.47.1797997607881;
        Tue, 22 Dec 2026 19:46:47 -0800 (PST)
Received: from [172.17.0.2] ([40.124.250.209])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d200eb5sm13379817a34.20.2026.12.22.19.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:46:47 -0800 (PST)
Message-ID: <6b2b4427.5585ddc4.c495a.e1b0@mx.google.com>
Date: Tue, 22 Dec 2026 19:46:47 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3495916694110839994=="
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
To: linux-bluetooth@vger.kernel.org, emcp@enser.io
Subject: RE: Bluetooth: btsdio: Do not bind to non-removable BCM4335/4339
In-Reply-To: <20261222-b4-btsdio-bcm4335-v1-1-150cc624a624@enser.io>
References: <20261222-b4-btsdio-bcm4335-v1-1-150cc624a624@enser.io>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3495916694110839994==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1251730/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.63 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       FAIL      0.29 seconds
SubjectPrefix                 PASS      0.10 seconds
BuildKernel                   PASS      28.91 seconds
CheckAllWarning               PASS      32.98 seconds
CheckSparse                   PASS      35.01 seconds
BuildKernel32                 PASS      28.69 seconds
CheckKernelLLVM               PASS      30.92 seconds
TestRunnerSetup               PASS      678.50 seconds
IncrementalBuild              PASS      27.02 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: btsdio: Do not bind to non-removable BCM4335/4339
WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#128: 
  sdhci_msm f98a4900.mmc: missing suspend/resume ops for non-removable SDIO card

total: 0 errors, 1 warnings, 7 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15120803.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: btsdio: Do not bind to non-removable BCM4335/4339

36: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1432

---
Regards,
Linux Bluetooth


--===============3495916694110839994==--
