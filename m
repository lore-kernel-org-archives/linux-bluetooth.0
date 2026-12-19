Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638814;
	b=GJC4IrnCaswusoTbG7kYB5YVFM1rOrQY2Ea1acjwCY7Beqn37HRCisFfWT/yADyRyRth
	 GYG0X8Vbos9jyFYiN4lLCAIGfIpn+CuR85El9bIHsTFZucHcXjPg4v3VEdQVoaVMPYREf
	 nZpnQVWmqRN3w1GclhnAG4Y2nGW2qIqDedfNMXN8oNHz3fcN/FMEECwCc/PGALOnoOFxg
	 saMhYae7vCcQKNPa2lnjwJ2vuFNzKBn0IqzhDPJAtA8KsbhTlYrdyUtcwFhsLbNd1RUa4
	 QXj6LihcoX9Kpn0NxnVNtJFmyo256hi7BaIuJ+OeW0iOH4TiiEhR5pv0PgkbatXuX9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=IWYDHxtTxO37DYCSFoPuTbdcDvqsQSr8GDl1vsytgrI=;
	b=wuDZ+6EwfrjEmE9tOgF1lxpMF5lV8B0fiAPGNFAvq2TV0bEAyKeEmznr1TMcWomBEybg
	 jklEtYvZdcZw4frX6PcFBTVhgKBa9zvlOZYBpKDgOv14x+Yyi+GEl+mM/ri4MuT6pD7oZ
	 Fr/Nn+5YnD0vf38OM2vR6/Bc8VeucwTs9M8L1lY+grPXRNrHn/YzP/JbcbxUW+cES5rCl
	 uNzQWOt+Yfpbr945WRrvR8AuWp/A2lL/2mxGm1Up7PGC6khWvP41YBnuqV4QeXL4/CRUg
	 ytVTqeOof4MxlA99wRE0FLkrcGssrlup6P8z1mmhEMH5ujsz6vbkMjzucA878n1VhWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWuDF42g;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2497E606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 00:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2497E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWuDF42g
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9245325b810so25129206d6.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 16:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638813; x=1798243613; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IWYDHxtTxO37DYCSFoPuTbdcDvqsQSr8GDl1vsytgrI=;
        b=dWuDF42guog9DR+T4T5h0FSoabHOB4PXlQCbRpwi/r1uywVKXuF+3mPuxl03pvk3Yb
         Dc9eJ9EU5/CgWq+gqHKCslqEsQW3hcS+FCQmIGoJCmDrihNZfD7Sn6GOLt2Dn8oxMtMW
         ZFPbsDtNvc2krlrSgPDfVd8bLWbYYV7d8mq5LyyOPeXgB9cCFI0EESGg8xeQ4Wi2FbaZ
         r1tx2/igZX54UlH4zqL4om4h4JbY0ky72gBFJMSmZzMYyYGkBHQ1w3NAAf9pLf/IcL3e
         OKKm4jFWRwV/qLNVLhUsTX9ptXQLo6n7uLwtKhhJeRcHNvOMEMGWVFGN/dpOAgm8yFY5
         L6KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638813; x=1798243613;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IWYDHxtTxO37DYCSFoPuTbdcDvqsQSr8GDl1vsytgrI=;
        b=C4i4Fl9AlzqSczcSV+BZsXgz2wSsRH9BO83hGltf17wq/KVwpfrpIvzNdhn3MRHLsd
         js207datT7NXl+Av7lTC06ofWcfnAObh7H79Y1TFYwTYx8UymQYX0gLXCB3qE5+sLJLI
         BL3v/nF0WfI553H9/k5KC9eKLXPrq30qhcnQcOwWTMXFqBTM5jUuG6I/7yDZ+uXz39d9
         RXbDPXxveWhv8Wqh1fGTH9q8dpIxEV5CwRG7SSIbXxsFsnS02dXmkEFWt8BwrBSaN5g0
         4Z1UoM8ZOM3O1wSlNMnLKhbdJ8OSF++eUwR8TfKbHLsVy9z+97ncryETSEzmhEwI9u3h
         pbwA==
X-Gm-Message-State: AB4q+uEFE/9MBzaR9BFswEs8c/7WgvgpEeHs3tRCLHJ3ObeI6av6XtBC
	4q//4+6/BVUCAK8zLhO9mw2eGyLMqK5cwl2eQ8LWXXQeFPCT+WN/Dr0nU4Uy9w==
X-Gm-Gg: AZFdTZdYD+pcsvXAmiTNhagNXTIv2rAWr0aEtoIxcwb6uHivevbz3lwBcHYFZIKaQzG
	KnE//wU2VA5CU313M9xU/5larY+UubwZZy7hyUE1VBxpIwOCYh4YIec4yeY954QyT1rlUb0UiHH
	b8t/8HkQ5HUDimS9RgGVGygypD3kKr9i/b1V8hkztlfIy5wJY0oT+jDZA6uvzfv2iXdltftTkdv
	VRkdt/CS6KAgsPEJnXYSdiE9d3ny4HZPfcxXulnNE8yihJhuEg6HmkC8Ybr5vsGB+r+LdHFORJh
	djHaHEqa8uQVcTH1yO40YqEHjklgnJG2hb7cxhiS+tDa0Nq8NzI4ZqROCcksnpXt6S10ZTpLcl4
	wWhKNaQnafROEuMcIY/X/7FdZxmkMS6mIAgoxpRF5hTT0mKekB6/C4k1XS4DcGSm90iRMutG+XS
	QJFmtnJ5HRa+iXGJyAXYZBzekRxyyeZ7hA1cWipJ6TBtn3EtEsh1xPKCY/m/sh4A0JzvZUuYkB1
	Oel1VMoHV3gX4A3PYT0hpxhhSflUeWmwZfsr9wKfMG7iIvPhcZkT5Hx80yWGCixfDI73YXaDxch
	LFUAkvc1
X-Received: by 2002:a05:6214:e8b:b0:924:39e3:fa49 with SMTP id 6a1803df08f44-9246eb03522mr3442636d6.7.1797638813089;
        Fri, 18 Dec 2026 16:06:53 -0800 (PST)
Received: from [172.17.0.2] ([48.214.54.113])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4244asm621166d6.41.2026.12.18.16.06.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:06:52 -0800 (PST)
Message-ID: <6b25ca9c.930e51f3.2ca44b.d88d@mx.google.com>
Date: Fri, 18 Dec 2026 16:06:52 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8015699078341284987=="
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
To: linux-bluetooth@vger.kernel.org, cochcoder@proton.me
Subject: RE: Bluetooth: LE connection event hints and temporary interval preferences
In-Reply-To: <20261218232240.784882-2-cochcoder@proton.me>
References: <20261218232240.784882-2-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8015699078341284987==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1248556/

---Test result---

Test Summary:
CheckPatch                    PASS      4.00 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       PASS      0.68 seconds
SubjectPrefix                 PASS      0.25 seconds
BuildKernel                   PASS      31.14 seconds
CheckAllWarning               PASS      34.61 seconds
CheckSparse                   WARNING   37.63 seconds
BuildKernel32                 PASS      30.98 seconds
CheckKernelLLVM               PASS      33.94 seconds
TestRunnerSetup               PASS      740.80 seconds
TestRunner_l2cap-tester       PASS      15.55 seconds
TestRunner_iso-tester         PASS      17.07 seconds
TestRunner_bnep-tester        PASS      3.19 seconds
TestRunner_mgmt-tester        PASS      88.95 seconds
TestRunner_rfcomm-tester      PASS      4.54 seconds
TestRunner_sco-tester         PASS      5.60 seconds
TestRunner_ioctl-tester       PASS      4.67 seconds
TestRunner_mesh-tester        PASS      4.56 seconds
TestRunner_smp-tester         PASS      4.39 seconds
TestRunner_userchan-tester    PASS      3.26 seconds
TestRunner_6lowpan-tester     PASS      4.45 seconds
IncrementalBuild              PASS      48.63 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1415

---
Regards,
Linux Bluetooth


--===============8015699078341284987==--
