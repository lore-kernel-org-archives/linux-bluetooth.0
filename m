Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798652224;
	b=bMXTyMlhuAL4GKCjAKJWub+s+Cfht9VKqzo53cEP6rMQuOcovPM18m/9Z6ttnNudMUvu
	 rhGh0zmWcb3kuo+hWCOe+gpQL+S4Wox65FXqMSdwx3HhMK8FjBhqFYHCNc9SOGyhh0aao
	 qZ32PFnTgACcfN4N0yhW9/pyQyv/JCtcWTHqWaBo9XGTddjmlmpxLGRLvhNLhxYmR8jwt
	 zjEOXmrYyNhSXf2l4EJxBgzQWb49+s2sF6nXlWVb8NhPe/d14LnkRPsA+9mvDyId8/yWq
	 qfuOEMXfxUhvewtXUgKqDH3XvG6JZSYUhhlsidCcGDBFlhPMsAcwpwR3dQJgKiSngdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=h1VRE0CaOLlZALxYmDrcN9qRWdgG81+MXbCnWN+49lY=;
	b=j9t1NMf/V1lCpKdz2pSvCI+3DbA8l8vQxJ3+eMH57F4SySreCnERKup8KbRK4iwqyFg0
	 Hh7VVokT1PBZtuQCkb46gkRk+BDi3N8xp1bLksXgWWc2sgJw59vny0m0XeMwiXR4zLG9l
	 DxDkuTDuawDsTJN/2hFdXY0VJFAeSt6MvSUeMG23b+Is0lLxVKzcEOVYlJvvWlPNle8gE
	 e8fNCtK7TGtId7clr77uZRwecZtDBITl9jLYrylqBwTixT8PKzu/wq5S2ges8ynC9OWuk
	 Uhp+OIlepLdNaQIIQJB4qWx2q9Te13z46nbyEe84V4TTZxbwhPiFg12SX+fv7y0eqrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLpyUdL9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B46C606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 17:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B46C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLpyUdL9
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-68254bbaa18so2383172d50.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 09:37:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798652223; cv=none;
        d=google.com; s=arc-20260327;
        b=YukTgpil1n4+RO3tdOZVIHgB39HcmXKZRrztF2pCclRj3b/AgFImTk0FIp4Pk2jM0S
         aMsD7leCyYKw2+loudzv4lh69f63fj8qU8AZIdNtG8YSeQV8jhj+OqZR//d0TWMFYDCD
         zaUvIdOYzhRDyq1SfyAvFQbOXlTzVVilCLX/LjkPgxOinl8h3jrH3V/np+rAaEVdTtaf
         uEceKM7DNSTp8+4ji+zQbhD5LyQE5Zwo3BGTOoXAFpFwtatPNrA2AMum45AXIgn1EM9Z
         oDfuS179EA6B0Qr1cWRE+IgY8Y349bLdX6ZJdceFYbFH2a8jqZ2BAx5lJeOt01YtFHdI
         WWGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=h1VRE0CaOLlZALxYmDrcN9qRWdgG81+MXbCnWN+49lY=;
        fh=4lGQI6056MBa4/oovMyIYaKLn+Wz/24RGvUivMmQP8E=;
        b=lPX+mzTcpkxfnYmyZlw39+7yGYgH/xCm2LnD8NAhSCPyLOi3+pDPqcAj2Pecj14i8r
         yOyY+l6+DWVfwaPdJGd7tu0BXSHZhvue75ZPMqG6mZ0MGxjOwuSg6esVQq7DA5cCmxHQ
         Ix+SpqFlfDm3n/bpvqTVCQLBRpr4mAiHPNJjkxlSdJwc6vohXcmWyl99IQKZKEzY3Se/
         OMRn+6Y8o7plw3B/UF+AJDnM+ZtTZI4Pl1bLEUpb6o6MQPS7mSM27yaXHNub7ugGnft/
         OI1LwE2ulJ8f3sQ68kBZJGH8+Z89vNxtBsyyp6NNpIDhn0wBOOMKaN78nIO5ZzSX9TPx
         RrUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798652223; x=1799257023; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=h1VRE0CaOLlZALxYmDrcN9qRWdgG81+MXbCnWN+49lY=;
        b=uLpyUdL9FALAfpOhqHaimWjb+23/BdCrJ1Fvkiig+VqdzdYYnK4dOq4h18ps4fGy55
         ju58B92y1ChTkRpb0H/ZLcqPZqH7JFyZ2fJBXs+9tuqRmXQ2yuGIpoY0C+VcHrFDI17l
         WaU4PyN9LlE0HpG7cwSdxow9Wgg4UwvW1JTJir/C6X9K5k3d1mK4x183sdx4d5B8obMi
         BPrDluJAJPj3HlpCB+kLpyDffv49hGwaQCOCJf2e9Syx0UY0yLepVQ3lGkoyI81rZWvB
         diUGIQWimeBMuqSHtROB+l9eGfo7NQpmZYWcp6rz8ZBb/EEX97WDEfwl3UV4248/SCYM
         zMVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652223; x=1799257023;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h1VRE0CaOLlZALxYmDrcN9qRWdgG81+MXbCnWN+49lY=;
        b=qoyq2in3cZNmHqh1BOPrTDxuAbRCT1LdfTNnlwkpHx6D4EpAMW9MR848b3PPYL7YAK
         Qmm8wrBziMn69Az8v0dpIlUEP5uGOUYhzQ7SBMR7rEfNBJ2W4XU1tcgjRZoQkFvtfiLj
         Vapmd5q3ffmHJcJDiyH1BCDFR9HzJS7CPpHvYTbJDt5y/1JiKPRsUdiARTNt/D8AYESM
         ePFwq/bY24IunOkVcBDNpU8RcGhcuRbG9OYkW0xtblLskZAhEgNPcB9PoB+9uTNMn+oM
         bpuPuz43HyR04GypF11azO2eWgx0uCr9bLoR3ok004i5oiLU4KfEt7eBA3rysddOTboH
         GZQg==
X-Gm-Message-State: AB4q+uECkL+oE7JY6FTYVYpqmI90rxdcsZU15DA8bEenLQNXVy6iSh0z
	srNeko2yCbS5xoR5Kt2q4CQGoDCjgvcO3IWbXjiUxJw8QrdohdmsZqD4M1U048Emw3pUM7QUy8X
	YDdPIuXzkXV0witNMsfJLk11jXHD38eLEaNTiZM1Pwp5I
X-Gm-Gg: AZFdTZcnWSiOKlWLmQoImeGWGpQwKYTVopL+pDY/7B5KR1tNJQurISi7xZVegKy5I6t
	4BmO1F9jKxnqap0YGa1iOC8LjNtLH29b0uxli9Dh40p9iwdYA1qARjavvf5KODTvewP8TK1vtv4
	WX7Bi4Xy9r1iH9Yep4GM6/rXN5wKsWDku67oNovilQIJ3qAdzEqgg0MVv+VoTwegOftwl4HAtM9
	x5w6CBzCFZrcBi/sY/NgDllpd+AFG7Uilz+46BFNcKcKtNxCeIgxKLAFS47yrrzRwQItvrbirxR
	PyqTflyYnb6miD4mayMZYIDECqL0e0yp5HhgFU6sF4u618875VvuFmWdLT0tMNkkK0NVcBBvH8F
	icsJeVWMbLTy4mmxlimarNu0MZnqVnzynkSQH7pNBrPj8URNKNY/JJS0tvg==
X-Received: by 2002:a05:690e:14c8:b0:682:55e9:6362 with SMTP id
 956f58d0204a3-68255e9670cmr3633544d50.71.1798652222711; Wed, 30 Dec 2026
 09:37:02 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 09:37:02 -0800
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yongyin Meng <mengslwyts@gmail.com>
Date: Wed, 30 Dec 2026 09:37:02 -0800
X-Gm-Features: Aa3M54ofma1wDDkKAixZTUuUu8iU_MyotuPDdirfySHxDgPKepak7Lw43MKPdl8
Message-ID: <CAGutVTOnV8nOu=5We_K42fEER=2FXCrHEwpr67Vmjb5-=NKxog@mail.gmail.com>
Subject: [PATCH] mpris-proxy: Handle termination signals in the main loop
To: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

g_main_loop_quit() takes the GMainContext lock. Calling it from a Unix
signal handler deadlocks if the signal interrupted the thread holding
that lock. A signal just before g_main_loop_run() can also be lost
because starting the loop sets its running flag again.

Use GLib's Unix signal sources for SIGTERM and SIGINT. They dispatch
the quit callback from the main loop and preserve the existing D-Bus
cleanup afterwards.

Signed-off-by: slwyts <mengslwyts@gmail.com>
---
 tools/mpris-proxy.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/tools/mpris-proxy.c b/tools/mpris-proxy.c
index e06b9ea3..c8fc4f48 100644
--- a/tools/mpris-proxy.c
+++ b/tools/mpris-proxy.c
@@ -24,6 +24,7 @@

 #include <dbus/dbus.h>
 #include <glib.h>
+#include <glib-unix.h>

 #include "gdbus/gdbus.h"

@@ -50,7 +51,6 @@
 #define MPRIS_PLAYER_PATH "/org/mpris/MediaPlayer2"
 #define ERROR_INTERFACE "org.mpris.MediaPlayer2.Error"

-static GMainLoop *main_loop;
 static GDBusProxy *adapter = NULL;
 static DBusConnection *sys = NULL;
 static DBusConnection *session = NULL;
@@ -95,9 +95,10 @@ typedef int (* parse_metadata_func)
(DBusMessageIter *iter, const char *key,
 static void dict_append_entry(DBusMessageIter *dict, const char *key, int type,
 								void *val);

-static void sig_term(int sig)
+static gboolean signal_quit(gpointer user_data)
 {
-	g_main_loop_quit(main_loop);
+	g_main_loop_quit(user_data);
+	return G_SOURCE_CONTINUE;
 }

 static DBusMessage *get_all(DBusConnection *conn, const char *name)
@@ -2950,9 +2951,10 @@ static void obex_property_changed(GDBusProxy
*proxy, const char *name,
 int main(int argc, char *argv[])
 {
 	GOptionContext *context;
+	GMainLoop *main_loop;
 	GError *error = NULL;
 	guint owner_watch, properties_watch, signal_watch;
-	struct sigaction sa;
+	guint sigterm_watch, sigint_watch;

 	/*
 	 * stdout is a pipe to the journal when running as a service, so make
@@ -3009,11 +3011,8 @@ int main(int argc, char *argv[])
 							NULL, player_signal,
 							NULL, NULL);

-	memset(&sa, 0, sizeof(sa));
-	sa.sa_flags   = SA_NOCLDSTOP;
-	sa.sa_handler = sig_term;
-	sigaction(SIGTERM, &sa, NULL);
-	sigaction(SIGINT,  &sa, NULL);
+	sigterm_watch = g_unix_signal_add(SIGTERM, signal_quit, main_loop);
+	sigint_watch = g_unix_signal_add(SIGINT, signal_quit, main_loop);

 	client = g_dbus_client_new(sys, BLUEZ_BUS_NAME, BLUEZ_PATH);

@@ -3047,6 +3046,8 @@ int main(int argc, char *argv[])
 	dbus_connection_unref(session);
 	dbus_connection_unref(sys);

+	g_source_remove(sigterm_watch);
+	g_source_remove(sigint_watch);
 	g_main_loop_unref(main_loop);

 	return 0;
-- 
2.53.0
