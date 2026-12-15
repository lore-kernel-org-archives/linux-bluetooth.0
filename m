Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324459;
	b=OwWxhhgKE26o9YEy/+fxkmaMSP0knhYAgZpLJaX9XLzdixbY3KhxiywnSAVDVyrQqh4P
	 riscq9wlrW+TmiTgbmT5NWP26aQJ3eM8k5t04BQ+6+vgPgYI7VzeGpAnX4QEiWnasastX
	 s42PbTE+d+dmHMkP6EB5/mQ48o92fgDPu5zT/s45rgzXaouxe2N2VOxDw2MNFlmupCQaJ
	 Aj1HU131dB+IPM93LdjZo2b00PgYrVIL3Kold9kkMyk7kDFj8MpFcy5fZIM0M4Zj0cYqN
	 4hfYNOEGZ76Pz5u81aTC5zNy1IhEQEaW+MZhj5IR67IsUCB5Ci6nZafZlEdnWYlFFyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=INqIplI/0B8xtfiAUgJHNWDMHMzK/wg0xAbx+DXVKOg=;
	b=GdLf1DpZ4pZfeKQfvraGSB4M+vafsVxIKhOLaENiUVYTRpKru6Zf87ppnh9+VYR5nLck
	 WPdnhZKJ8AMGX6YlHM+3X+db+Lgv0M5oz9EhSerkj7O874IcsNOi9CItrwWSFpBt4g4yE
	 7a6DFGP3Nrb2WxflyvZH6PAufoBa7ttMbyKM5UuW6FsQ9mlAkyDcNU6ARDU/C8cCslaMt
	 N43SEHJOvLCHwkvwgN668e/rdyHsgUjoKc/yVQ2q2J3YWy+lOhif1/sGLv24ESu/ByRNz
	 8iLOIcwTKYCfOllU9L9HXzVPqXyLWsgICYDdq2Vdm5iJDPYPeaK3gjNcCxLvVfpfd3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EwruZaBA;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF29606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EwruZaBA
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f037bc348dso4115225ad.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 00:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324459; x=1797929259; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=INqIplI/0B8xtfiAUgJHNWDMHMzK/wg0xAbx+DXVKOg=;
        b=EwruZaBALTSKmuNHQ4ItTiJtMHuMYtFw/x5v+JpUDN6fUa9XztzTLYMXi8MgjA2O5j
         t7Q7fgPZg4fdu5HQH5ifgrIjdQrmlgU0xusRdTaJ2ugyZgQv9bplRSfFABVGrU8Zi/5G
         1HC2kkgWb7Js1S5K2tiiEx0MnH9SZ1yK4WplTAaVFv9kJ3MJwj5NFUe/ozzd3W0CEImQ
         pWSZERDs1IKeNGeHEeCtqECwlnud4/AJOzfwJ9FIVZxxVYcb6TjPoNTxmvhaSowGYT+W
         LOFPuuZcSo30J7CwJVrrnlYIzpdWbr7sKI2s5o8y0GBwqtO2wIwbIyk+7I+1po+XwntR
         NnuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324459; x=1797929259;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=INqIplI/0B8xtfiAUgJHNWDMHMzK/wg0xAbx+DXVKOg=;
        b=GJJTQxIrt+Eep6m46ucDaVGE9FlW7in8Xl8vGViUK2QKDWEEmsZG0liMZkhVJ0Ork8
         YWx5IzdybGeljEOJ4fMGWJbxCQ2ww40cE5WQCbJizHGEWggwS3+xi19DVk9XEhGNbdcO
         kxilNTlH5xSV6u9uDGwZcnhU6uwrN57z7ssqc9Nl3Gyx/8R3XmhBTj/DvVnaTt6LEYGK
         USI0pY8ThBc8fOuRdWsJXmGYVwrcAAycf1UkFB5wfX3Ek8fm0XQYm5w8pur/DeTdFiqV
         4p6miDJhdWlGwEOOEuXqgUwVNfkM8cuTj7CfBpSUOC1UwjwIUAym4bQeMy0f9PNmkD7a
         JJsQ==
X-Gm-Message-State: AB4q+uHvF9gYoAZqVDKRxsmm91QeQuXS4v+3dBJHeoUt2MRIiRfiIucS
	nPDJHvBdJNck5dsE5u8yr86tRWhTGdSg/TsIiZYhOyCL7trD7ng4e7IfKeAXiw==
X-Gm-Gg: AZFdTZdb7sJhGzlLd5DMb2qyKzhGaLfcxqF7Exfs+DbelXtETiMIu5dRKWQ0q9fQlMb
	TKdI7rsPbsqrO8VLNAz7pX039HmpozTFmYKF26+r/6TtbafVDa5bO4DPSdQkBqUEvsHM+lcqD5J
	5arbHyocfKxX7dCZ6+EeQMaSTUD/SRaSjppEMbztg3WReCg/3WqsJ6jzb0frvKWzXI9cs6SxSKn
	F/rHPWs1/QR9hQXDvHwnuSuTO1v4ba30UDHpSuWTmF6tnDqZgTeNYpmqIg1bfZfVtEM1EdNYPpN
	LSJFT3ocpvPguugPTiRwMOgjqP9jKTh2jx27U1BonfZzZI0+3ZbOvD3tpLNSCXdRiTOmh5poMpE
	378CReAWC8/Un2bQG/A8Ou9O2rpW8XQ43P1imjj3IC799Ajq+94+hBgp62l0xsu9iAcSUP2LUJq
	IhPemGikifjOr82aPK3lp2vQurOOdosdria3iLsfUWAnkaqXuge6fNRsLs3WNOy5BCdDcQdt1Yg
	kgZcMxm9/6QHndka/DG2JNbN0w5il2OCQ/0lQbJq1FW5KE19ghBXtjaLC6fSttkofPjtEiGiWfU
	SxpKEQ==
X-Received: by 2002:a17:903:3c6e:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f5049ff0d7mr14293475ad.41.1797324458672;
        Tue, 15 Dec 2026 00:47:38 -0800 (PST)
Received: from [172.17.0.2] ([4.155.111.2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a59c3esm11858855ad.35.2026.12.15.00.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:47:37 -0800 (PST)
Message-ID: <6b20fea9.0bb27a81.1e4d29.2976@mx.google.com>
Date: Tue, 15 Dec 2026 00:47:37 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3409780727930208144=="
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
Subject: RE: [v4] Bluetooth: RFCOMM: avoid HCI lock inversion
In-Reply-To: <179724805750.10628.2178519142543685700@gmail.com>
References: <179724805750.10628.2178519142543685700@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3409780727930208144==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1242866/

---Test result---

Test Summary:
CheckPatch                    PASS      0.83 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.20 seconds
SubjectPrefix                 PASS      0.05 seconds
BuildKernel                   PASS      31.81 seconds
CheckAllWarning               PASS      35.71 seconds
CheckSparse                   PASS      37.82 seconds
BuildKernel32                 PASS      31.15 seconds
CheckKernelLLVM               PASS      32.93 seconds
TestRunnerSetup               PASS      757.91 seconds
TestRunner_rfcomm-tester      PASS      5.59 seconds
IncrementalBuild              PASS      28.98 seconds



https://github.com/bluez/bluetooth-next/pull/1371

---
Regards,
Linux Bluetooth


--===============3409780727930208144==--
