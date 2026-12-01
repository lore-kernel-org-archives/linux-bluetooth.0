Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107960;
	b=4gb0AA89yW6v3qe+WbfSic3ENoAppX85qiIwwc7/S7Ar12z4meTI/1vDcXn7ti3TqnPN
	 9wH2xmmP++H73m7jL5ppwQyvyOklOZITvZ+4xPx+47RTOKrlqqHKrSByWDQPvTKNl3YFn
	 e0wFmodf5TxzVkza7/uV1KIjwYGn9heMNkpohAPSuIoUlemTKAHXhTKFyQNjsqJZlrrKI
	 w1r913Pi+YpvMV7nXPuiSoLgPtpbHTju+GhnXhITFtTc2c7jiB/BY7AqPJPFAzS8o0JCL
	 400O8retWTdj56rdZFuty6S7Lu91uaelLA8GKv+0aUpDtjt7NdGvqbRrvV1OuriA8+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=KgyFq8GWlwOJUyD2K0ciYJDSRIMWtqSAVlssSKIpF+c=;
	b=pdDVZpznzCAP/02WT0hvxjxbkq8jMagnuWI1Zqq7NlsZdVk/FmPHRlDQ6U1YjPHDhleO
	 xXLFF3biK4F/Ptw5u/XH36rJcD96gRoGkiQILtjZkJTHxTN3ZWinhfZUvqBq1+JOkerGa
	 +5z9ov3VJuTMGDzHJPgtXfexNmcc47m+IbtAgvDSTIW0WJGDWXbCDq8eOuNpfrz5v9jyQ
	 G5XeEQPUsi4mFNMU7jvawVW7IEAELdtJ+vrKgkpNw3YGP8veRwfloJkAbaJG7XAJv8eDU
	 rOeELaW5gIBdKRVGACIT4Hfity2koAHBW51eKdIFSyvoP3HumBeBGrgJvpakQEUT+Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wbKVwgbG;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ACF606A696
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 06:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03ACF606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wbKVwgbG
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-716d052dc23so5559346eaf.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 22:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796107957; x=1796712757; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KgyFq8GWlwOJUyD2K0ciYJDSRIMWtqSAVlssSKIpF+c=;
        b=wbKVwgbGV4tPWfbhYPuJAa7RdDxzx8WQ+KmHbv+cuaYhZKDrU7YdlI+P1ReSzuDqq5
         E8YW5uO5Wd16iRcFk5ePSmktvJk6LuTHDIb3bNJRNhm557ZKGHmuWjaa3EMTSo9y2y61
         /S5fYR8SDJ+W/CAL7VPz8VofWKScRzDzKl0IsEHxAWQhFldlbMgXU2gMQahwyA4LJYB5
         p8g0ZqNOIzoFHmcuZHeAOLme4KgR9gTO4eZZogQMvzXxJ8YnIWyK5pdb/oyXUEMKVlJv
         RkbP79jrceqWeW6ekskwzDZ9QU4g58CzYEmn13DMK7rp/HWMxxks9PdnuQZU8I+CymBJ
         N/rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107957; x=1796712757;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KgyFq8GWlwOJUyD2K0ciYJDSRIMWtqSAVlssSKIpF+c=;
        b=2WPVtUen2rKmqiFpsm/a51fVDgz+JlKTrwU5DAyBlaSC7DOOwopnohWtGjm1bfIhxK
         mjsIdxoo53/BkuI1cs/r9TYQtgKZO/G9XxYH1N3K8Ji9kUkMQ6VvBIR0PfEzBdGxf55W
         kzMzpb20yrC9h16UcsKYdJfNzoBx2M/qcc2gR7XZbIQfk/MIyqK/75LqfF8tTpSZs7zz
         2Vn9Nwjfqxl8KuF6ltzIYZaPikjftxMzeCJojC/usJxocOJdUevzpXEUBgPTKlNJ0Ygk
         krbcodRvMsrCuIjsrAyvsXQ1MhMcnlPMYX/ogbxz3oAnY14SzpcfIpZxehwPzcePUAKM
         Yk9A==
X-Gm-Message-State: APuU4Z9Cr6s5es9NocvC4PD8ucwNw8Zkj3W1lTbWlyUxDfGr6mRozXK9
	RUhgyN0r+w/I5EFF2nCui2l6XrVtBmBSJuYk/U+vSzq4w8WeJn76myTmN6Xwgw==
X-Gm-Gg: AZFdTZdEod4sYy6+gXhUTSCkQnhJeWrMb1pxgfi+1xygeIeMB1Dd51ia+/PVMOcDXN2
	QSqKrGrbCJ5a7BPJrjAMBHwVjCPsRl7mxcHXrzRPe0H5bwEkRgxaaZf3jPQLn+XOz1l0DMztxdn
	tI8jpez33CLeJutYTmDbHbpyJpRv8WYCHkLldSo281sX0EXkR+AH9f5OiQbGx7q6JLMaFnZNyMX
	x4Fom9//GbWaZ5iY8SUcIfo7amEV1TKLEklNfHTK1dtbZnP8OzsbQy3cbmu8E7VXYN6MDtBf+Hx
	NMyurqumGkM+xAJW/QGpDKGbScELPx/vui5+pYKDfKNyqslELWVu18ApGLc+5iK7cu00iWDe3fG
	o2Qzte2yCLmVmG2ESecetwehtNTUGEPNxNMo+zWnp0xOdsUGOo14eiJlbTT9X6GP4RuZocOHuwZ
	eyQopPROME4KNSK3CWInGzIrmHFiDLE91+OqDpq+nS0ABdse37CqmOBWin9db4kYpjUabf285ss
	na2zk8X8YY4HwKyzPCoREQcxK3rYpLo+gFd0awP2WD3i0hqXEtfzEPyeAuK
X-Received: by 2002:a05:6820:1507:b0:71b:c012:423a with SMTP id 006d021491bc7-71bc01242femr3747480eaf.84.1796107956949;
        Mon, 30 Nov 2026 22:52:36 -0800 (PST)
Received: from [172.17.0.2] ([9.234.7.246])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86385358ca2sm11118644a34.21.2026.11.30.22.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:52:36 -0800 (PST)
Message-ID: <6b0e6eb4.e7863585.26b1da.fb3c@mx.google.com>
Date: Mon, 30 Nov 2026 22:52:36 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5261888736979654466=="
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
To: linux-bluetooth@vger.kernel.org, deaner92@yahoo.com
Subject: RE: Bluetooth: hci_event: Ignore Authentication Complete for non-ACL links
In-Reply-To: <20261130221722.530577-1-deaner92@yahoo.com>
References: <20261130221722.530577-1-deaner92@yahoo.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5261888736979654466==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1227360/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.57 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.27 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      18.49 seconds
CheckAllWarning               PASS      22.04 seconds
CheckSparse                   WARNING   23.45 seconds
BuildKernel32                 PASS      19.57 seconds
CheckKernelLLVM               PASS      19.35 seconds
TestRunnerSetup               PASS      403.43 seconds
TestRunner_l2cap-tester       PASS      15.11 seconds
TestRunner_iso-tester         PASS      11.32 seconds
TestRunner_bnep-tester        PASS      3.00 seconds
TestRunner_mgmt-tester        PASS      85.18 seconds
TestRunner_rfcomm-tester      PASS      4.04 seconds
TestRunner_sco-tester         PASS      5.09 seconds
TestRunner_ioctl-tester       PASS      4.36 seconds
TestRunner_mesh-tester        PASS      4.18 seconds
TestRunner_smp-tester         PASS      4.03 seconds
TestRunner_userchan-tester    PASS      2.95 seconds
TestRunner_6lowpan-tester     PASS      4.08 seconds
IncrementalBuild              PASS      18.59 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: hci_event: Ignore Authentication Complete for non-ACL links
WARNING: Non-standard signature: Assisted-by:
#164: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#164: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 17 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15039405.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1263

---
Regards,
Linux Bluetooth


--===============5261888736979654466==--
