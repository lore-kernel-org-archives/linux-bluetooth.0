Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796326324;
	b=p72C466BcUT4vPMUw6Pfrb0JYxxVIOSSOr4tfJB+vZ/EmM/3dkQ1en3cbbrkPBQNvudv
	 wM5U/n/YUp7ZzkFUW8zfbNJuSS9X+mcnJofIof1b9ClTH4a9BzsvRmaCyu8dAKh/agJSf
	 iQMA0W8EfMucvvuCoEDIk+kZOu/ja+gL7hV34/fT6akR3vv+i/AglCjtMoJp8L+aUI2pJ
	 /+fbPTFrVwYthieJTsw6HYoZTU94kmKDSvRJjIMlr/cOGjXqmXODYofWh/3OL+VJp1ImA
	 FeVh2FANV4QuEPZp+uHLNxpc9qvAYL1dzD9mRfw/nbmHDyaBNK2Jjzoz2MLWwRnH6yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3ktZY1ExqNVFmr13auIu5KsQSldtkcf+vWoi1TR+zpY=;
	b=QTGRT1uGalT9uQvAEz+asNqKBn8y0Fffms1e5p0U8wx+hrBZf1SuPuYP8d82id3VlKy8
	 BwALQ4fw7RojjZtBeK590AIEqe9PKdp2Gu7v6Xziflmq22sPlgffplu+PVVv1LH61t0aA
	 7/jlpJb6+AVBzGxQmJfU2DssielP4HB+Ug5hsXdN+VgW7IVEQum+IEh7Sliv4P+399fjM
	 Eo8lwGAAuvLgZtSLKDZJdNtWMiXsg0WWYCRYeXXwttYKyLkrVhKHFynk/uGeh8P7h1AuZ
	 Q4LwHzZmc9/+4CO/2TAQoHq1E3LduR+1qYj5N9OAr+68LQaGnz3xLKXI1urAs7P2dbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=acyt0Skv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08365606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 19:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08365606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=acyt0Skv
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f9938cso188752c88.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 11:32:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796326323; cv=none;
        d=google.com; s=arc-20260327;
        b=q9SM2FzGTgsQLXhZiayspJYDeeQm09krPBR29xbx+RF4MPSuZapYGOabMDgtQCPvQr
         xLYwvbUe3JT1HTOXhx4hNA6vHa8b3NvyBjMXyQ8dPfk8DNYV7Rf7GUIaIJ6eBWVQ/qt0
         7HG2qyE8fC7DbsO9V100ymynWuYNPsm11jLWnLdKAEQDYlEj50s5PeA6jsNBynDAShEn
         mFHf3OX1tWLhBmCCgH2tkfUpUsud617+x4MaIqiyYRCsKtvbxD2y49OBYp6jHVvz4U7P
         jK4CZqfm6PJupfMM54XvCnACuCzNWuJ5IldSoLcx0I5YN8wxPNnbbNWpqxpI2aoXlomj
         iwoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3ktZY1ExqNVFmr13auIu5KsQSldtkcf+vWoi1TR+zpY=;
        fh=qro3a2WgBvl1Qx9SbpXfQMyo0CR4TgxrfCndHii1LQ4=;
        b=MZoU4Lf2hJ8kBnROYDvPG9PnJMLRRagU8Fxad0f+qIbB2pkwQTpaoaB2BFUXcsOdUt
         G6luTRLcBlV/N4pp3/IK6g2FE/VJFC6cCNQ/Vd3AcIp1EWA6YJmN4GCMrgG85UOgJJLt
         xr+uCVN9WWZZTQ3RbbbJsEhlSG+3RE7KDbaLOg18rxAjJdtbXRmzpOUffiSwX5xST3+U
         M+rlj0UdsP2BKc81u4E550akTLVCHV35Fk2HWQBB+PZrJp3cSpyfbw9KTYotTHx5ihqn
         V9DmUjHxWKKDvARGl69O+KB5EnS8aZ4aEeQCrd5ogrj69JyXEdoHVUSKaPh2vRGLcXxf
         YfBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796326323; x=1796931123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ktZY1ExqNVFmr13auIu5KsQSldtkcf+vWoi1TR+zpY=;
        b=acyt0SkvwZTTZBMsJ9liBPG6YrgpgNSMsaZ77Yzzvbkt5i8mD+8H6KmIGIFPPI1iOY
         g3ZKhM1WSJMnVJkTDMNvnDTcLqkW3n9tGxrYL8lcVqKGlvKv82lZrc1Jmpo8zJDDz/1Z
         VfckL9QEy09cr52lso35p9kn/n0ui1h3jZPmo3zi63SuHLmffMhoWyibC7TitQrgZq/D
         7jxO30oY7U56Ulelc31D7vJ8rFKrlHNZJ45sT+HyRdM3O21WxfXzEXoIaKEeFncv5NK8
         S4DxCgjuarhWQvKnNki3zEtsX0l1P28W89YoTKc4uJblahk3T1L5yV5PjH+DIyyCgmGW
         1A0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326323; x=1796931123;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ktZY1ExqNVFmr13auIu5KsQSldtkcf+vWoi1TR+zpY=;
        b=LKDt9udp1tCSft0RpfjGyAL7NkEPkhX5fJ5DZDBIrcevaYu7quK9VDGrPPdpgvb5bO
         RWMBtO5BG/1DcgVHV9HSsbhwIwc6ugalnHbKlL0wcWllCx9oohhRHiwXCThHaPcFiK3m
         1TmVj6NJGVtd88i0tETJz40JN5gNjsC7e/Wqob8oG9LPd7av9eyspl8XXhLucs106+x0
         yCcWQhzABNjDLt8wqrz6R1zS3sj1TYbj3fBT8+7+9NFH3DWWV/oOmcAbzkGKvZPHaAwG
         4HXa+CwAxClZr3KxVaowsxJQxcVrAvWZUGuMlaHAGchX1PMZHq1Zm7MDxyCxyG/fTgTq
         ysuA==
X-Forwarded-Encrypted: i=1; AL+hErEZUQguf/Hv4NYdsqIkV6Byp3vskct9C/+WkMXzYOdwhNfEDuNKljnYBJjeOBeZsm+ZWFngd2nN3/uuxQVCNJo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ikFHODipDhvR0tPW5HHtYCkpYMzhav29vahd9xYT/eDuSjCSv
	wH9yXvWPJBGuGk0AdYjDt9uUcdrOmLnFlKMQlyxyAHm7DZ3/Fo2NgcN4io4wBPQcc1+Vz5Ksq6N
	kHgsk4i8oYgY6TXxRzv0xCDHSk1QvrjJLFLWhT/p+
X-Gm-Gg: AZFdTZeqQUa7O2T1H4PYUnhty5OX63NHtDbskT9TLs03Sb72s2wjv6qb5efcjW7yPc4
	9UAxa4JtFPfvnbVnVf9AJyh0fwuOqB2s7mPtlcmeNtpI7Lcv6ct34LUHpYcFJBMXKcPwLduopUD
	WUdCdjtbGedsJYkGpvyoeRb93UTgBpN634sNh50WEeBMqZBqJJeWEXUEhDpwlu5ylYv9gMTJ5xP
	C97i4c9SkZNu2D2xz9alpnVDMqoBpL2WsuI/fmYmR9+cLpiEK8L2vEw+CF5PqST0C2ReH91NPyZ
	3yDaprZRcGbZ0wY9xLLlQFiSurtpt4LQyWGfYQuqvnn2m1YXW4CeyIvx3rYADBvDfezkTV8lIjb
	Z7L8yZu/S48WnM4BTShzX2I4qCZb0R8HM8sg7PlUdKrfgL4chc6ouls4/oh84CM22ETqy68s2aF
	dHN7SEEBVlY/uLIVb38wq2SsMIMisFfl7llOoIrMLvum71iMWbRwHym24wuG5QvebC5RdaeTyu2
	jMFoEyt7Sd3edev6dguDVGDhQggGfpQQKqdNg==
X-Received: by 2002:a05:701b:2403:b0:1b5:bcec:8fa8 with SMTP id
 a92af1059eb24-1b5bcec9204mr7829960c88.23.1796326321850; Thu, 03 Dec 2026
 11:32:01 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203105952.3324247-1-sashal@kernel.org> <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
 <20261203175322.4123696-1-sashal@kernel.org> <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
 <20261203181504.46492-1-sashal@kernel.org>
In-Reply-To: <20261203181504.46492-1-sashal@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Thu, 3 Dec 2026 11:31:46 -0800
X-Gm-Features: Aa3M54pfnhTTWHucWKFV1q3v7vP6Lb7MwHIRkUlFwia3EwttRzqdUBbwdrO1HZ8
Message-ID: <CAKwvOd=gucwxJKenHmmkJBjbYcLwvJhont-hkfrFVYMDRdRNgA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
To: Sasha Levin <sashal@kernel.org>
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Ajay KV <ajay.k.v@intel.com>, Kiran K <kiran.k@intel.com>, Rosen Penev <rosenp@gmail.com>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-bluetooth@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:15=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> On Thu, Dec 03, 2026 at 01:01:48PM -0500, Luiz Augusto von Dentz wrote:
> >By clang 23 you mean LLVM=3D1 as well? There is a ton of other errors if
> >I enable CONFIG_WERROR so I assume this is just checking for new
> >errors in which case we need some sort of history to compare to.
>
> LLVM=3D1 is the usual way, but CC=3Dclang is enough since the option only
> depends on CC_IS_CLANG.
>
> You don't need CONFIG_WERROR for this. All of these warnings are tagged
> -Wthread-safety-something, so your CI can just fail if any line in the
> build output contains "-Wthread-safety".
>
> Could you send me the build log with the other errors? I've been
> fixing the new clang 23 warnings around the tree, so I'd like to see
> what's still there.

We've been having a few maintainers dragging @$$ on merging fixes for
nascent compiler diagnostics, such as -Wunsequenced-volatile. See also
https://github.com/ClangBuiltLinux/continuous-integration2/pull/943.

We could use help from other kernel devs that also observe these
warnings help provide reviewed-by and tested-by tags on the
outstanding patches. :pray:
--=20
Thanks,
~Nick Desaulniers
