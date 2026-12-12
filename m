Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066526;
	b=H4BCkAKuO2FVeBwN+at2TJYII1bwbOXiya7QaXl+x/MfBig0d4T4HvNkZHZZ/YkMVfsP
	 bzNzbpRPuDFIDrVllUo1GgM/pCMiYj0v+Fl+bdGzPOin+cm4XXLG18oKcPE2O6YQ3pS3C
	 HTa9jrk+iIsX6kAsAB1OtEnQ6RoAycwN7G4mS07EJ1pfjE+4dleqomVkCbLUiN2hg6hv/
	 /J8Ir7ytGONb2kRkSxw8OixBe1YkqhQPNUdAFlJUtRzehL4R/stU0gu6yIKNaYAy01E6U
	 hfuqyc4wgm7qH7T1nCgyOukGxcuDTX0Y4EGPjaQIDSEgP7jt37wuqHBBP+wcDXLOeeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=2eiAmud2+/R21tMksi+Kwzg7AXDR9jMaAWglM3KH5Xk=;
	b=WCPL1KSUluIOJqFW402JdakgUkVmZvvclYjJaeXuEMaNoUExkFrG1o9k2B6oxPwkCshG
	 giNSQ5FHp6plpcXmXHZ2YB54u6rsVFpLIlkzgA3aFnJNixW9CeTxqB/3FcynfikwJlS68
	 gf9fnTXJ8SxwFQ2ZL292vFlpqlMR6Wz5gTtetFmMGXiqcnTWy9Nvw99w5hA8+P+P24SLE
	 1uJNsX6NB2M9s9/+wRgCAC6Lc0I6KEFsygHxXX0TO6yPneaK2kzK5ZyLSAXozKv64BxZQ
	 f0ENuHtMpikEXbv8eiGFbnvJFwayBGCTYtz9v2v6cOS11/rSOhpVUvOZXEz7CQq4keg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUME0DZ4;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DD1606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 09:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76DD1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUME0DZ4
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so829044a91.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 01:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066526; x=1797671326; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2eiAmud2+/R21tMksi+Kwzg7AXDR9jMaAWglM3KH5Xk=;
        b=dUME0DZ433TTv5t+4KwvDH3rjnA5FNBbTUU0WA1+S7HfBM6xOdv5Zkm9ytWQCHuRfm
         gNNEAOaZkon/gwPFG8uovt0ZSZwmFodyX4UfPuWcRB/IUyxU6a4C+M3d0ZrArreQ/XU0
         6Zy3tW97+opqNlEQhBULqIf0sd+uIQD0XB+DgcHvqueSCowv7EKgEZ9mmF4FO/nONVEq
         +Q7ZolaskT/mVsN6hfQ3vD608jw115t11H/k4hZsAhHrTIzAqW141r1IsAn+hUEJxY1M
         UNjw7CyTnrY+pbTmZhPFDk8shTK0rKFHILSD6KXO/v8gs/aYR1fJcVIzbUX3/vTxDSXC
         wgUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066526; x=1797671326;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2eiAmud2+/R21tMksi+Kwzg7AXDR9jMaAWglM3KH5Xk=;
        b=W4+Oh1Vuwajdcz6+YvgvoKm1aovCNd2mu94jlWs4KFixiv0Vewguvl6VgfJmZlsxoK
         RHgUixwTQ5uLa5gAqHhoirqU/qdsEMK5vykUZFzqoiwmRprv7yJyGqQENJ2/Azp8U+7l
         928QfXM/XT1UFmBnEC4ZuefUC0i2hVFCPt1fTgVWuWvoggId4gBkSWmtJ2zV8n7KkPJ3
         OHVhSZQ/cWtxQKHNJg2XWDlGy3xmAOT9yzN890NokelBgXQCSvo3ZXXMmdYJJCL0f5V7
         522/A+4+lgSqh8aA/VhTWdsPFwhC450EJZxm2RHg5lqqJ0SODAkOE6ecgtGrBVjKt5Ke
         WEAg==
X-Gm-Message-State: AB4q+uH3/+0HCjE79b7oQMGnYbkEZy57wUdN1eb9C3DFLz3K6PFuQfgx
	5VVxztwQbepvAl7RjO5UQV4eZ72Z3i4zXt5LglVE5tVn+3/1MB31xvdWH1OmsiCv
X-Gm-Gg: AZFdTZc4pi4WxyLnUouRzEjdALzBA2ruq3ceVtIshwPTefo0+qeWnilZG8VoOMWD8Bu
	VXSTHkXDpTV8dM8pePqPgxohhDzMbBMPaLnjg3dubr2MobkiGQgxPCEmJ2aw5p0FyzxSogXNs2h
	vzMNtT7BgNv1CLo2BTN+dhc0njxmwe7FQ/VHsJVYRR4vJSSXTJm0aWCUmkWFghcgffoNZ7pheQe
	QKOEsX+GdPQxYGMp5iqCEE/QgLXLZfgUIP23KTb6bBRTxrBggykzVW2aOL96TvzyjTda7bh1bRy
	Lm66My5xqX3qWwYNBg79xLaRekIbpULFNFaT4TDjr4jH+LaiIju7IBGmFRHPkeSKpkoYTovbcO4
	J/swR06gOXjthpWoN7lSuiPwp7Oy6bCN0j/tI8dDOdsKKQfyqwHrMLeETr8d8CL5kkcIh678Hy9
	VTDYpOpyald2M33VdW55FKbk+8UxeFzw2GXeg2Srluj2q+MatXAS2XI6wwSqgjtVWKp7Raklt9f
	x7G4ZsFELYo/vsLEuCXamy6klQGsCG+Dw/WYLkfaJZLHBV5gGNUWp8uI3S+O8mZQ4d2f/ePNpYt
	p0/Ips4RBYDyTJt1hWhenNJxigEjNVGSrK8X2flo
X-Received: by 2002:a17:90b:4c8f:b0:3b5:2790:e0ee with SMTP id 98e67ed59e1d1-3b8dd499788mr988733a91.51.1797066525683;
        Sat, 12 Dec 2026 01:08:45 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-177.us-west-2.compute.amazonaws.com. [3.42.157.177])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea0a0885aesm258279b3a.39.2026.12.12.01.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:08:45 -0800 (PST)
Message-ID: <6b1d0f1d.9ac388cc.7c3d3.bdd4@mx.google.com>
Date: Sat, 12 Dec 2026 01:08:45 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0677214605724945042=="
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
To: linux-bluetooth@vger.kernel.org, soy@txemaleon.com
Subject: RE: Preserve AVRCP across A2DP role changes
In-Reply-To: <7c7e8c52ad93f5de946574b9d660e83527314f4a.1797012617.git.soy@txemaleon.com>
References: <7c7e8c52ad93f5de946574b9d660e83527314f4a.1797012617.git.soy@txemaleon.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0677214605724945042==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240337/

---Test result---

Test Summary:
CheckPatch                    PASS      0.51 seconds
GitLint                       PASS      0.29 seconds
BuildEll                      PASS      13.38 seconds
BluezMake                     PASS      206.89 seconds
MakeCheck                     PASS      3.10 seconds
MakeDistcheck                 PASS      106.27 seconds
CheckValgrind                 PASS      109.52 seconds
CheckSmatch                   PASS      186.57 seconds
bluezmakeextell               PASS      66.94 seconds
TestFunctional                PASS      948.14 seconds
IncrementalBuild              PASS      210.03 seconds
ScanBuild                     PASS      724.27 seconds



https://github.com/bluez/bluez/pull/3035

---
Regards,
Linux Bluetooth


--===============0677214605724945042==--
