Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324111;
	b=VsWzf1uR0+nZWGD8vs7XRVnQy1+tAUaGImqb4b0MpSgCsHtI5XdKxlcS+Zk01+sQ7i0/
	 hd0g23+Yjz2pGjRapHDwFrgSRsXk3J8mvkwe9EcnJSXVU5N8Lr15Z97TxR2ago9u+bvlH
	 BNq5QcjIEpuizaeNDYCHZzy1Cc6Qr22VuHJIiJJ63UCSaMYSZw5Y/O/6OmsT9bQYaSioH
	 iPm16AvRhf1A3GItGtK3goROt/nrdE3dBJ1t/jn1iMA/RIrmaI2kFNcYSyczZuHulW3E0
	 I0HZ9kmWbJgu3+ClHicmUsIMvspd6enh9DXgm3uJkZGdAbEmPFZhDA9htwod7IwTosA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=9B1ru85X6ObbbhMESB0lMq+Hi+IiEknnW+/5ueQKZW0=;
	b=l+bla73ZcgWqMSnsULQiiqpw1INWgkXFKv49EdkcJMthOhtU/J/kT8GmCwZuxD7AmAHQ
	 HkeKdg4PgxmxELMod9n8ySnAuyIbhYJSIvITFc0zmJHzPOxfN+DTNJCB9QRc+H/hDnEE1
	 HbzMDjRud1r7iob2YgeP9yE6fzhhTCE2wabO4WscEX2wS+mbu0kplWkg0ZUuad3MwoK/M
	 EdRxfiLuDdcy7sNswIeZDEBQm7me569dpWrSNMGPCtMRbhONXy0/tq8RFNVBvn2Yw69xs
	 yLqCX31PIhdbOAhhqKZ10wx8jQ4dOe/Y5l6xYnKkqfs78EoiKQpA8kDiTGDQKhPZXSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfM5tPjm;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9C3606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfM5tPjm
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so229978b3a.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 00:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324111; x=1797928911; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9B1ru85X6ObbbhMESB0lMq+Hi+IiEknnW+/5ueQKZW0=;
        b=dfM5tPjm/kj4UUw1P5wAfGJbpfXfn0CCXKoXsLAquJl56atfa1vODgm6U2kU3p/Uih
         46G1/9Ac7XDwsX1s+Hf0ywxCu0DUaAqfVY9mw2QY23qGsMWW2oazEoP37r2b0txZXo43
         WeSKOG+H6RVi0rOOqzvviB1yE/XNc3Z+Y4lb5UiD6l7lpr7OOqDB9jaFhv+24+zG3Lxz
         LcsiLeRUn2UYEVmYJurXZvg8OJJsNcPdlyFZCHRR8uWZmtOYIb8mj++B7zZkqZWDoULJ
         sOuaLlMwosuWrM2sjH3KB1HsrFt2SCfMPPBolZ6mCUAGzm4Hp1uVze0TW9kjJCkaCyGE
         AS4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324111; x=1797928911;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9B1ru85X6ObbbhMESB0lMq+Hi+IiEknnW+/5ueQKZW0=;
        b=CwsokPesGVWUXYGWMn1Kaw5ex+u52PiQrh/9elptWfQ7H/9RGi1Onj3HD+3ORTvKjm
         en/0Toj8BZuNReyP6kiYB6P3/NUYq9h25HVFpWZRd8vEyNvIhQDADU3lPtLBOM9rj86v
         kQTufrFW3DTl0C6cI8fKJjeXnQ4wNmzhBpDp56NpdNUa1+Hm982N8Am7IWi7OBOlT5Sw
         3xVBjjeEVJxfwtnLzd5USDs0iUeoO6I0c+/dHoUZjB6/gHKU4RMBQpnNwyFUl1czbrMc
         eEm9HGXg33E7J8mWLixBtzCHY9a/WlIg5iq1wBW1CYHJfCMkwX1W29NWVpIAyx+l143e
         TWDw==
X-Gm-Message-State: AB4q+uGc6+p9VoXZKT5D+hbFq66MDIHZaJhMofw+Q4xHQP1ev3iD4FS4
	Hz/CT4Ga5veO2PJVQr86a3Aaa4ZVA/LdLDUzgfBIWo0GlW8paVwfifwdswgo1Q==
X-Gm-Gg: AZFdTZcWT2vPGCppI4U+fvG4y/Au5WcGYc/PWSI+kbg+SY28gQ59nyrR7FE8GyA0yb+
	9dudh1KtR1nkyLkW8Nl1U20vUxoTYmoM55sjyJTsLNRyokDbitFETBuRTE1/Fw4cJ3rsFSvCPAj
	qvYUKUDCSIMZgrMp4ndw/VWSIdCEMwDrWjw6Ga57xI6OjS1lbgDX5EaX5FCM7p+HbZKtFR8UTKe
	A4dJnqpC/gQLeFgSGeWZIDb6jqX6AnlhIkbr3aQs9/dbTLYkI744hgKKF851Lywb47ni31vwGI6
	y7+Le7WwlI35/P1HBce4SEHy0MJszK9owEadWqEjtmpe2kRyeWAkNPN8FfIJCiPkZtbXD+2kClu
	JxRKcjeIym55Pxzh6yFTu1p1Ld816XX4HEADKxLvApnZYSpdNKjewi1Gh+A4X/7C25Nuk7IwFLv
	pbOVohv6SRzEtNlBKKnppcKmR6TKs8kKZ41bzN0niVesErG9Jh8KkcB665sg3Qr3NyN95xhXhhw
	fi5T2t2yL34g7XNjuY3QnX/UgC1ycb0uwckrhcfOHxm+1/eq/icZAKdSaSmiLbJ
X-Received: by 2002:a05:6a00:a244:b0:8e2:dd61:31c4 with SMTP id d2e1a72fcca58-8ef4f6eae85mr1195156b3a.29.1797324110732;
        Tue, 15 Dec 2026 00:41:50 -0800 (PST)
Received: from [172.17.0.2] ([52.156.133.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79aed5fcsm1237214b3a.27.2026.12.15.00.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:50 -0800 (PST)
Message-ID: <6b20fd4e.aa7a7bd8.89eae.e8b3@mx.google.com>
Date: Tue, 15 Dec 2026 00:41:50 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1049056880805002210=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Bluetooth: Fix discoverable timeout and broadcast sink QoS
In-Reply-To: <20261214194039.1187754-2-luiz.dentz@gmail.com>
References: <20261214194039.1187754-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1049056880805002210==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1243411/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.80 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.51 seconds
SubjectPrefix                 PASS      0.15 seconds
BuildKernel                   PASS      19.67 seconds
CheckAllWarning               PASS      23.30 seconds
CheckSparse                   WARNING   25.86 seconds
BuildKernel32                 PASS      20.08 seconds
CheckKernelLLVM               PASS      21.13 seconds
TestRunnerSetup               PASS      478.22 seconds
TestRunner_l2cap-tester       PASS      15.48 seconds
TestRunner_iso-tester         PASS      10.93 seconds
TestRunner_bnep-tester        PASS      2.82 seconds
TestRunner_mgmt-tester        PASS      83.40 seconds
TestRunner_rfcomm-tester      PASS      4.04 seconds
TestRunner_sco-tester         PASS      5.04 seconds
TestRunner_ioctl-tester       PASS      4.17 seconds
TestRunner_mesh-tester        PASS      4.10 seconds
TestRunner_smp-tester         PASS      4.00 seconds
TestRunner_userchan-tester    PASS      2.86 seconds
TestRunner_6lowpan-tester     PASS      4.02 seconds
IncrementalBuild              FAIL      21.83 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v15,1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
WARNING: Non-standard signature: Assisted-by:
#137: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#137: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 144 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15090565.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v15,2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
WARNING: Non-standard signature: Assisted-by:
#131: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#131: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 16 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15090566.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v15,3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
WARNING: Non-standard signature: Assisted-by:
#145: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#145: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 295 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15090567.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):
##############################
Test: IncrementalBuild - FAIL
Desc: Incremental build with the patches in the series
Output:

error: patch failed: net/bluetooth/iso.c:2605
error: net/bluetooth/iso.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"


https://github.com/bluez/bluetooth-next/pull/1375

---
Regards,
Linux Bluetooth


--===============1049056880805002210==--
