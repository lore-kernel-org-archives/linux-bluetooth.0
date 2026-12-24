Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129935;
	b=3LSzyrWBFvLwfvGcsbmFERngCQZDCgUFqqM1dsQDSS8qlU7krlXNIWAYLkJcEEvTtVC9
	 rpRJCLOPPT2sYemJZGFTrQfFfY4wUpRBPcxtcKguBfH/DgDeYVxIRh9D2E8rtNVBjsqhc
	 Lt1yUN/gniF22gpm0k+RrvHssp9V7mZM0kj5DclEqT+EO4cVXSR4uKbIls448gO6b4jut
	 +R82RrXqbs5HAo6fgQia1G37Se8vthi2Oe1zw2lMv3Cl23stCH4FEh79+m6BHU/Rp4K61
	 q8Ld4SU76KOOlazxrgUuGeblj6UlS14ZYLw2Y8p0NoYlIdMW5NvlghtvidJsPH6BoHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=H9VmpofHNF6fubwWFEcllv4IC6bkGZQSeCSqQfZ9adk=;
	b=fQegMGLfHadIPOSndZaEGcZXGgNfs+/D+Ax/zla3rgbiHtldFpYtIPPdOlNwYGfPn8Ys
	 sK+RhwJtsgTtdDCikh4kSX4kjqdfu74AfxEWuGjgjYWbxPLGDtfNCj4zwiXgrvfjdTgUh
	 w5xJAGN6VGgbw39jgA216zPAwBz1ZQSgncJrj0MecSOO3mNCtBeMDYY37GKm4Hb1cna7F
	 w6XY4ySKHZOXm61i3iIa0x1l5n7dGShtZ7rkqgtcvQzEuTsbzwXC5c1eoNWnwR8adYsr6
	 zaQowSTz+BEgAb74kat2j+hddIFz3Bt/VnZiX1apAY9TdAvsuxtni8ntF1/lf3K1q8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrCOwcJn;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C69E606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 16:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C69E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrCOwcJn
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1452455a91.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 08:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798129935; x=1798734735; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H9VmpofHNF6fubwWFEcllv4IC6bkGZQSeCSqQfZ9adk=;
        b=IrCOwcJnwbCviDr5WSFL2E7001jzNA7nbNpojFf/Wjr7nmTJsWsxRL4yYiKiZPfRTt
         oqiudLwezKtLwLt1omjEOblLSqqFX1j5aMvdTXJKTohIqFvIYKPs/vqO+tqFxP+yKZz/
         hlimGWDxBofvBIxEhVQvzdS5gzxIvG1mY5XWIdLe9Q1c7seDxg874LSeiwHjMpZowKrA
         YBzzRn5X+v42OdTJHBfeDE/GJYRWS/jLaCtlG1MFt8z459PtI5YPQAiv942e2ew2dHCN
         FVKJCYp4ITMEIcUF/OX2yHgBxos1JAojNIQ7FZEZfYkkPnp9vSzMq78AInPBh22dcjQ5
         LeaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798129935; x=1798734735;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H9VmpofHNF6fubwWFEcllv4IC6bkGZQSeCSqQfZ9adk=;
        b=XDIAyTb1Id6+Go28UNKeL3LOKK7m1DiYhXqgLWHVWBx9JmP9dip1oLHpwGJvk8Ll04
         Ju8QWSoBegsINWvsgceZy+SGTSX9h4KGtnGylONuDCnSDY9aX7Pvc93LGUJoLnS4qzxf
         kXKIuhoCC3HgoxZCRF9UW3lZUeMel7iAis1kIta65GCEOb13mVnsQ5651aV+45Sya8jl
         PkW0EyWUK/rZKtLdx+ZGZszxzDFW00Xzc97Wnw9YwsmmI3hPTIg2oH9SvGkQWRadVhWB
         qpsXta8fDfF4Q9kp4F97h6ofe92oKz30Bx61sCsL8q+2bXqKNG9PINTAHjVeAT6a6ElI
         6W6w==
X-Gm-Message-State: AB4q+uG20s9L4l/c4C3LC8jBjHqczJXNKhcXIoKdA3UDeRBw2HPcJV5V
	61gwdcvfCGhPi4i4dGQiHi8gLkUPtm/tKvBDFntatKoZ9Q/Fb0U/BOeIrbpTXA==
X-Gm-Gg: AZFdTZf0wb0KMqNKyCn+7yZxLqc5gWweTxHE05foGs8AiWdU/Ry5ER6qHdB2rlXEtgx
	yAnSBKON8xCkjdOYrI92yV3aJpazrphBRThi7R+rIL4E+4KWut/jYIeoidQnlUjyQIidh12cVax
	bpXVrWSh57ONQPkzKxapQmTAeqZZUZGEpIT2PhstH+nlbKr6jy/746tlBjW25f341cMnqeoMym9
	iRX5a+b7ig0Kh8z5CEYBGMFf1RVpf+fAs2R7eudsYfjX1X/ShnwnGvkFYYSq7eXuaHnD1a/f99d
	UlXAy05y6rH//x6swpCtkPVQfGA+yLt9pFeVcTiLy+HN2OPqXyl0S7oAxkFclszl7S2XqjUihUJ
	xBgeLEEePEfkoX39dBk1LIpZclDdYwDOB9nfT8GOgl1Gb8wzUKA4WxJfKqK7pRUAFJ5qciS+jy2
	UDM+E2b/u0E60R7CZ/uDJvWe0RW66/7uxCQ9acNSWz2Yu/CICuxa+psHuPOPUf+hlS21g71Dq04
	pbyeqKWWAqPuQQrcli1CEJzlQHJLTRIvD5o1Xj0/SF8rp2eCGve0a9L1k0uxGCnHC3jLaD2YFlS
	ZcjWqadf
X-Received: by 2002:a17:90b:384c:b0:3bb:c4b9:3ae9 with SMTP id 98e67ed59e1d1-3bbc4b94901mr7681270a91.26.1798129934659;
        Thu, 24 Dec 2026 08:32:14 -0800 (PST)
Received: from [172.17.0.2] ([20.99.236.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm28516000a91.1.2026.12.24.08.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:32:14 -0800 (PST)
Message-ID: <6b2d490e.90095e73.191b0c.179b@mx.google.com>
Date: Thu, 24 Dec 2026 08:32:14 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4218063671645439363=="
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
Subject: RE: [BlueZ] monitor: Bound untrusted USER_LOGGING fields in print path
In-Reply-To: <20261224081256.345617-1-akolesnik@astralinux.ru>
References: <20261224081256.345617-1-akolesnik@astralinux.ru>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4218063671645439363==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252959/

---Test result---

Test Summary:
CheckPatch                    PASS      0.28 seconds
GitLint                       FAIL      0.20 seconds
BuildEll                      PASS      15.95 seconds
BluezMake                     PASS      231.14 seconds
MakeCheck                     PASS      0.72 seconds
MakeDistcheck                 PASS      118.50 seconds
CheckValgrind                 PASS      118.35 seconds
CheckSmatch                   WARNING   236.81 seconds
bluezmakeextell               PASS      76.02 seconds
TestFunctional                FAIL      1652.91 seconds
IncrementalBuild              PASS      237.39 seconds
ScanBuild                     PASS      893.75 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ] monitor: Bound untrusted USER_LOGGING fields in print path

6: B3 Line contains hard tab characters (\t): "	ul = data;"
7: B3 Line contains hard tab characters (\t): "	ident = ul->ident_len ? data + sizeof(*ul) : NULL;"
8: B3 Line contains hard tab characters (\t): "	packet_user_logging(..., ident,"
9: B3 Line contains hard tab characters (\t): "				data + sizeof(*ul) + ul->ident_len,"
10: B3 Line contains hard tab characters (\t): "				size - (sizeof(*ul) + ul->ident_len));"
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
monitor/packet.c:2293:26: warning: Variable length array is used.monitor/packet.c: note: in included file:monitor/bt.h:4220:52: warning: array of flexible structuresmonitor/bt.h:4208:40: warning: array of flexible structures
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts20-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3099

---
Regards,
Linux Bluetooth


--===============4218063671645439363==--
