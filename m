Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015057;
	b=VvIqFB9T/Op1RcM82C3ORsz0qIQt0TKHfZ5o3QYhZoPLL4Qf+wIjaI0Fki7zQvTZE/eb
	 cgl/CqlITYpKlsP/zRhtZ7EBDgWwq3Be9UiYRCacS20eR0u/jdSqpG+52lc9Po/xqFaU3
	 F01ywWQDgLm43e/5XKuIB1d8r+T8uyMmNjgk5Vk4/bXE80zpU5OBX25QBwolCjIda1JTp
	 Ns94IheRGr64i3iVBsQlzA/SCwzF9lyIbWMVa2/quxvGbDLzWl4oIEwFmBrxGgVdzg5md
	 oArdMKttpkhgyz+ihS2sGKuNQ3Lc6cLme08/rzidkmCNTDhO9TZPsnFFR1IB0PIqtnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=DkjcYTBLf7BI5HJNzsAhDGd/XpTLPuGKWYtGWU4AZjk=;
	b=eRkcSGAX7u4SozleZK/eUiOIUuszmjge8a1MGc1ovSUS0Hcx/k4aDNvzaIc1a9CwewZb
	 R0PzMo3ELY1uqnvX5CeNv/EkgTX7kdrM3CyLBtK3Z0UY0Nlq3NcHQJeQCBtDVcxjoBTR4
	 wMnrYikfV4OwDZ6kfXlBzdwUtahcNgGIwTsqx8G4NEibexvJCjqqWxEwcrc5CrfuMbRIZ
	 GXuOTKkj4xrEoMfjxzhrifIePnl5eWdn4laclgVqEstSMlnYaJUzVma1f/O/JXa/Aspe+
	 eukey3Xc2w4zstk56/dHKqWhde4IdrYiT2pGBGWJfSDY4gNB4deXpcF063O4P0g6bRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3hzJ0wh;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4552606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 05:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4552606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3hzJ0wh
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a05b210703so4640393b3a.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 21:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796015056; x=1796619856; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DkjcYTBLf7BI5HJNzsAhDGd/XpTLPuGKWYtGWU4AZjk=;
        b=G3hzJ0whOswb9fcvpIhzvCYR3/CF7yCoPl7lnEmgis7Xzechp0e5wSF5BNJqW6NfJ7
         Ny1VOxM64HryuqvPB4jxHA5G9+ZSJ3ZYnhuXiujY3yxK2Vc3I6i0aqdiWUIC/xHCue4I
         91s21HhHpoC43z145oI1eAxClPWmVBYq1+8lVrwkEQjc7muQlZkO161tCVqjNXsLs3qR
         r33E7oalwOnsyhp3xV0jtOn39iANJV57oqV/S5TjmfBlDXY965BeijJRdJEEtKA4l9YX
         Qjxu5Z6dLa0jWvGsfR0D80b2g2Cw3wnuHTK2tun2o10g5c8ypxJB5Ab95asBENcqFApz
         FhTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015056; x=1796619856;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DkjcYTBLf7BI5HJNzsAhDGd/XpTLPuGKWYtGWU4AZjk=;
        b=K0hMLquLSCFM10MFDzCjTU4jmQ79ytskYZsnV3YoeUna6BzXePkTMl9tIraFIprAZ3
         DeTHtRPrJoRvPqBFUayo0iccu1EC7/eg75MVIpr37qz3+uFyjFrIEbBgd++c51Ag8wYM
         HyPUPQXAUD4dnNVFbxiTxYvr0GjoeayCPvDVLbiqKEUREH0v/TkdxSyqSieyE7VhgY5T
         swL7ZJ6+BgxtsjbZtKAmQyNo3QVi1i6tZzpTLvP17tAwX8I1cNssdAm3ypOnHoEvPBvd
         a5b2avCQO3nqY+B74yHgJBL/agnnx0OH0UZypxfKDJxCesYml5V5SL/LGQxrUtLdRz2C
         1lSA==
X-Gm-Message-State: APuU4Z+8nZWJ7VasbjACXwx/2WQfxZkIoVZ1ZFNz1nviZ8Z9OOjUJUjA
	VN6mRCIvkimSZIaOOWSQhWc2DULuOypDA0yVv74tl30nPsI/533I6Ub3l9+j8g==
X-Gm-Gg: AZFdTZeauyi/DOIaKbIndiU8scs0enOkcDptvtCrScrUDG2B6ixGFYB91vv/HrjWkNx
	/dEYF/5QbzcmNFxuVqSIq4dUkVIGfwZhZbs1Mbqu5X6lsOuo498Vrwsr7EM56B8ael+tEiRhx5B
	ZTW7SUsLsEnQFLpTQ3LdgKrtn6jF6OVoy3/tb8kaymSoI5f3DWwhWuIT+TDvCo6RmSH5Hdteqah
	7OM5x9ZV9PVRf887RwzGw0XRz/vl/4x6LCC0CE5eK0H+eI8No8dU2qgJl3Kem7Q1al6uKK8oTAy
	cbxdDm74NQ6vEgoEGM+a0AZJXnJqLmAU2pefGlpZYyy+Kyt0mmcG2R3bbxTZnB1TQZsGLKtaqyO
	p0C1xPNo8XyU3L2Rb1jp4tMwt4ctCqcHupXdgmj/S2DA8ei6TpcgYzLlhokQz0OfVQI6dnYtxCK
	XETMMd2ppqoUuDcneuc36+8FMRRmqmTXQqcpJEeCT5Cb17paV3XYltPYztHlVQVTEPghnayN3Nr
	Q4GbjipFv1g533AjXyBfPYBcejsJtvi82aYAUkbi9VysmsR47oPWdkKcxn/T/Q=
X-Received: by 2002:a05:6a00:c311:20b0:8c8:e7ae:5ab2 with SMTP id d2e1a72fcca58-8c8e7ae5b89mr23978876b3a.53.1796015056082;
        Sun, 29 Nov 2026 21:04:16 -0800 (PST)
Received: from [172.17.0.2] ([20.115.213.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c8706844a0sm17146771b3a.1.2026.11.29.21.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:04:15 -0800 (PST)
Message-ID: <6b0d03cf.36144473.2c56ca.0ae8@mx.google.com>
Date: Sun, 29 Nov 2026 21:04:15 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0304859645320975935=="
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
To: linux-bluetooth@vger.kernel.org, oss.patchbox@gmail.com
Subject: RE: Bluetooth: btintel_pcie: Clear bus master before freeing DMA buffers
In-Reply-To: <20261130003300.1166041-2-oss.patchbox@gmail.com>
References: <20261130003300.1166041-2-oss.patchbox@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0304859645320975935==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1226106/

---Test result---

Test Summary:
CheckPatch                    PASS      0.48 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.19 seconds
SubjectPrefix                 PASS      0.05 seconds
BuildKernel                   PASS      24.59 seconds
CheckAllWarning               PASS      28.38 seconds
CheckSparse                   PASS      30.83 seconds
BuildKernel32                 PASS      24.79 seconds
CheckKernelLLVM               PASS      25.19 seconds
TestRunnerSetup               PASS      567.32 seconds
IncrementalBuild              PASS      23.98 seconds



https://github.com/bluez/bluetooth-next/pull/1251

---
Regards,
Linux Bluetooth


--===============0304859645320975935==--
